package com.scan2attend.service.impl;

import com.scan2attend.dto.request.*;
import com.scan2attend.dto.response.LoginResponse;
import com.scan2attend.dto.response.UserResponse;
import com.scan2attend.entity.*;
import com.scan2attend.enums.Role;
import com.scan2attend.exception.BadRequestException;
import com.scan2attend.exception.ResourceNotFoundException;
import com.scan2attend.mapper.UserMapper;
import com.scan2attend.repository.*;
import com.scan2attend.service.AuthService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
@Slf4j
@Transactional
public class AuthServiceImpl implements AuthService {

    private final UserRepository userRepository;
    private final StudentRepository studentRepository;
    private final FacultyRepository facultyRepository;
    private final AdminProfileRepository adminProfileRepository;
    private final CourseRepository courseRepository;
    private final DepartmentRepository departmentRepository;
    private final UserMapper userMapper;
    private final PasswordEncoder passwordEncoder;
    private final com.scan2attend.security.JwtService jwtService;


    @Override
    @Transactional(readOnly = true)
    public LoginResponse login(LoginRequest request) {
        log.info("Attempting login for email: {}", request.getEmail());
        User user = userRepository.findByEmail(request.getEmail())
                .orElseThrow(() -> {
                    log.warn("Login failed: User not found for email: {}", request.getEmail());
                    return new BadRequestException("Invalid email or password");
                });

        if (!passwordEncoder.matches(request.getPassword(), user.getPasswordHash())) {
            log.warn("Login failed: Password mismatch for email: {}", request.getEmail());
            throw new BadRequestException("Invalid email or password");
        }

        if (Boolean.FALSE.equals(user.getStatus())) {
            log.warn("Login failed: Account disabled for email: {}", request.getEmail());
            throw new BadRequestException("Account is disabled");
        }

        log.info("Login successful for email: {}", request.getEmail());
        org.springframework.security.core.userdetails.UserDetails userDetails = 
                new org.springframework.security.core.userdetails.User(
                        user.getEmail(),
                        user.getPasswordHash(),
                        java.util.Collections.singletonList(
                                new org.springframework.security.core.authority.SimpleGrantedAuthority("ROLE_" + user.getRole().name())
                        )
                );
        String realToken = jwtService.generateToken(userDetails, user.getUserId(), user.getRole().name());

        return LoginResponse.builder()
                .token(realToken)
                .role(user.getRole())
                .message("Login Successful")
                .userId(user.getUserId())
                .email(user.getEmail())
                .firstName(user.getFirstName())
                .lastName(user.getLastName())
                .build();
    }

    @Override
    public UserResponse registerStudent(UserRequest userRequest, StudentRequest studentRequest) {
        log.info("Registering new student with email: {}", userRequest.getEmail());
        if (userRepository.existsByEmail(userRequest.getEmail())) {
            log.warn("Registration failed: Email already exists: {}", userRequest.getEmail());
            throw new BadRequestException("Email already registered");
        }

        if (userRequest.getPhoneNumber() != null && !userRequest.getPhoneNumber().trim().isEmpty()) {
            if (userRepository.existsByPhoneNumber(userRequest.getPhoneNumber().trim())) {
                log.warn("Registration failed: Phone number already exists: {}", userRequest.getPhoneNumber());
                throw new BadRequestException("Phone number already registered");
            }
        }

        if (studentRepository.existsByRegisterNumber(studentRequest.getRegisterNumber())) {
            log.warn("Registration failed: Register number already exists: {}", studentRequest.getRegisterNumber());
            throw new BadRequestException("Register number already registered");
        }

        Course course = courseRepository.findById(studentRequest.getCourseId())
                .orElseThrow(() -> new ResourceNotFoundException("Course not found"));

        User user = userMapper.toEntity(userRequest);
        user.setPasswordHash(passwordEncoder.encode(userRequest.getPassword()));
        user.setRole(Role.STUDENT);
        User savedUser = userRepository.save(user);

        Student student = Student.builder()
                .registerNumber(studentRequest.getRegisterNumber())
                .user(savedUser)
                .course(course)
                .build();
        studentRepository.save(student);

        log.info("Student registered successfully with ID: {}", student.getStudentId());
        return userMapper.toResponse(savedUser);
    }

    @Override
    public UserResponse registerFaculty(UserRequest userRequest, FacultyRequest facultyRequest) {
        log.info("Registering new faculty with email: {}", userRequest.getEmail());
        if (userRepository.existsByEmail(userRequest.getEmail())) {
            log.warn("Registration failed: Email already exists: {}", userRequest.getEmail());
            throw new BadRequestException("Email already registered");
        }

        if (userRequest.getPhoneNumber() != null && !userRequest.getPhoneNumber().trim().isEmpty()) {
            if (userRepository.existsByPhoneNumber(userRequest.getPhoneNumber().trim())) {
                log.warn("Registration failed: Phone number already exists: {}", userRequest.getPhoneNumber());
                throw new BadRequestException("Phone number already registered");
            }
        }

        if (facultyRepository.existsByEmployeeId(facultyRequest.getEmployeeId())) {
            log.warn("Registration failed: Employee ID already exists: {}", facultyRequest.getEmployeeId());
            throw new BadRequestException("Employee ID already registered");
        }

        Department department = departmentRepository.findById(facultyRequest.getDepartmentId())
                .orElseThrow(() -> new ResourceNotFoundException("Department not found"));

        User user = userMapper.toEntity(userRequest);
        user.setPasswordHash(passwordEncoder.encode(userRequest.getPassword()));
        user.setRole(Role.FACULTY);
        User savedUser = userRepository.save(user);

        Faculty faculty = Faculty.builder()
                .employeeId(facultyRequest.getEmployeeId())
                .designation(facultyRequest.getDesignation())
                .user(savedUser)
                .department(department)
                .build();
        facultyRepository.save(faculty);

        log.info("Faculty registered successfully with ID: {}", faculty.getFacultyId());
        return userMapper.toResponse(savedUser);
    }

    @Override
    public UserResponse createAdmin(UserRequest userRequest, AdminProfileRequest adminRequest) {
        log.info("Creating new admin with email: {}", userRequest.getEmail());
        if (userRepository.existsByEmail(userRequest.getEmail())) {
            log.warn("Creation failed: Email already exists: {}", userRequest.getEmail());
            throw new BadRequestException("Email already registered");
        }

        if (userRequest.getPhoneNumber() != null && !userRequest.getPhoneNumber().trim().isEmpty()) {
            if (userRepository.existsByPhoneNumber(userRequest.getPhoneNumber().trim())) {
                log.warn("Creation failed: Phone number already exists: {}", userRequest.getPhoneNumber());
                throw new BadRequestException("Phone number already registered");
            }
        }

        User user = userMapper.toEntity(userRequest);
        user.setPasswordHash(passwordEncoder.encode(userRequest.getPassword()));
        user.setRole(Role.ADMIN);
        User savedUser = userRepository.save(user);

        AdminProfile adminProfile = AdminProfile.builder()
                .employeeId(adminRequest.getEmployeeId())
                .user(savedUser)
                .build();
        adminProfileRepository.save(adminProfile);

        log.info("Admin created successfully with ID: {}", adminProfile.getAdminId());
        return userMapper.toResponse(savedUser);
    }

    @Override
    public void changePassword(Long userId, String oldPassword, String newPassword) {
        log.info("Changing password for user ID: {}", userId);
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));

        if (!passwordEncoder.matches(oldPassword, user.getPasswordHash())) {
            log.warn("Password change failed: Old password mismatch for user ID: {}", userId);
            throw new BadRequestException("Invalid old password");
        }

        user.setPasswordHash(passwordEncoder.encode(newPassword));
        userRepository.save(user);
        log.info("Password changed successfully for user ID: {}", userId);
    }

    @Override
    public void changePassword(ChangePasswordRequest request) {
        String email = org.springframework.security.core.context.SecurityContextHolder.getContext().getAuthentication().getName();
        log.info("Changing password for authenticated user: {}", email);
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));

        if (!passwordEncoder.matches(request.getOldPassword(), user.getPasswordHash())) {
            log.warn("Password change failed: Old password mismatch for user: {}", email);
            throw new BadRequestException("Invalid old password");
        }

        user.setPasswordHash(passwordEncoder.encode(request.getNewPassword()));
        userRepository.save(user);
        log.info("Password changed successfully for user: {}", email);
    }

    @Override
    public void logout(String token) {
        log.info("Logging out token: {}", token);
        // In a stateless JWT system, client discards the token. 
        // We can optionally add it to a blacklist here.
    }
}
