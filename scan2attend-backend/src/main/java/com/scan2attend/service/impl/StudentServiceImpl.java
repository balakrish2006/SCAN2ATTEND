package com.scan2attend.service.impl;

import com.scan2attend.dto.request.StudentRequest;
import com.scan2attend.dto.response.StudentResponse;
import com.scan2attend.entity.Course;
import com.scan2attend.entity.Student;
import com.scan2attend.entity.User;
import com.scan2attend.exception.BadRequestException;
import com.scan2attend.exception.ResourceNotFoundException;
import com.scan2attend.mapper.StudentMapper;
import com.scan2attend.repository.CourseRepository;
import com.scan2attend.repository.StudentRepository;
import com.scan2attend.repository.UserRepository;
import com.scan2attend.service.StudentService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
@Transactional(readOnly = true)
public class StudentServiceImpl implements StudentService {

    private final StudentRepository studentRepository;
    private final UserRepository userRepository;
    private final CourseRepository courseRepository;
    private final StudentMapper studentMapper;

    @Override
    @Transactional
    public StudentResponse createStudent(StudentRequest request) {
        log.info("Creating student record with register number: {}", request.getRegisterNumber());
        if (studentRepository.existsByRegisterNumber(request.getRegisterNumber())) {
            log.warn("Register number already exists: {}", request.getRegisterNumber());
            throw new BadRequestException("Register number already exists");
        }

        User user = userRepository.findById(request.getUserId())
                .orElseThrow(() -> new ResourceNotFoundException("User not found with ID: " + request.getUserId()));

        studentRepository.findByUserUserId(request.getUserId())
                .ifPresent(s -> {
                    throw new BadRequestException("Student record already exists for this User");
                });

        Course course = courseRepository.findById(request.getCourseId())
                .orElseThrow(() -> new ResourceNotFoundException("Course not found with ID: " + request.getCourseId()));

        Student student = studentMapper.toEntity(request);
        student.setUser(user);
        student.setCourse(course);

        Student savedStudent = studentRepository.save(student);
        log.info("Student record created successfully with ID: {}", savedStudent.getStudentId());
        return studentMapper.toResponse(savedStudent);
    }

    @Override
    public StudentResponse getStudentById(Long id) {
        log.info("Fetching student record by ID: {}", id);
        Student student = studentRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Student record not found with ID: " + id));
        return studentMapper.toResponse(student);
    }

    @Override
    public StudentResponse getStudentByUserId(Long userId) {
        log.info("Fetching student record by User ID: {}", userId);
        Student student = studentRepository.findByUserUserId(userId)
                .orElseThrow(() -> new ResourceNotFoundException("Student record not found for User ID: " + userId));
        return studentMapper.toResponse(student);
    }

    @Override
    public StudentResponse getStudentByRegisterNumber(String regNo) {
        log.info("Fetching student record by register number: {}", regNo);
        Student student = studentRepository.findByRegisterNumber(regNo)
                .orElseThrow(() -> new ResourceNotFoundException("Student record not found for register number: " + regNo));
        return studentMapper.toResponse(student);
    }

    @Override
    public List<StudentResponse> getAllStudents() {
        log.info("Fetching all student records");
        return studentRepository.findAll().stream()
                .map(studentMapper::toResponse)
                .collect(Collectors.toList());
    }

    @Override
    @Transactional
    public StudentResponse updateStudent(Long id, StudentRequest request) {
        log.info("Updating student record ID: {}", id);
        Student student = studentRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Student record not found with ID: " + id));

        studentRepository.findByRegisterNumber(request.getRegisterNumber())
                .ifPresent(existing -> {
                    if (!existing.getStudentId().equals(id)) {
                        log.warn("Register number already exists: {}", request.getRegisterNumber());
                        throw new BadRequestException("Register number already in use");
                    }
                });

        Course course = courseRepository.findById(request.getCourseId())
                .orElseThrow(() -> new ResourceNotFoundException("Course not found with ID: " + request.getCourseId()));

        studentMapper.updateEntity(request, student);
        student.setCourse(course);

        Student updatedStudent = studentRepository.save(student);
        log.info("Student record updated successfully with ID: {}", updatedStudent.getStudentId());
        return studentMapper.toResponse(updatedStudent);
    }

    @Override
    @Transactional
    public void deleteStudent(Long id) {
        log.info("Deleting student record ID: {}", id);
        Student student = studentRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Student record not found with ID: " + id));
        User user = student.getUser();
        studentRepository.delete(student);
        if (user != null) {
            userRepository.delete(user);
        }
        log.info("Student record and associated user deleted successfully with ID: {}", id);
    }

    @Override
    public StudentResponse getCurrentStudent() {
        String email = org.springframework.security.core.context.SecurityContextHolder.getContext().getAuthentication().getName();
        log.info("Fetching current student profile for email: {}", email);
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));
        Student student = studentRepository.findByUserUserId(user.getUserId())
                .orElseThrow(() -> new ResourceNotFoundException("Student profile not found for user"));
        return studentMapper.toResponse(student);
    }
}
