package com.scan2attend.service;

import com.scan2attend.dto.request.AttendanceSessionRequest;
import com.scan2attend.entity.*;
import com.scan2attend.enums.Role;
import com.scan2attend.exception.BadRequestException;
import com.scan2attend.repository.*;
import com.scan2attend.service.impl.AttendanceSessionServiceImpl;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContext;
import org.springframework.security.core.context.SecurityContextHolder;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class AttendanceSessionServiceImplTest {

    @Mock
    private AttendanceSessionRepository sessionRepository;
    @Mock
    private SubjectAllocationRepository allocationRepository;
    @Mock
    private UserRepository userRepository;
    @Mock
    private FacultyRepository facultyRepository;

    @InjectMocks
    private AttendanceSessionServiceImpl sessionService;

    private SecurityContext originalContext;

    @BeforeEach
    void setUp() {
        originalContext = SecurityContextHolder.getContext();
    }

    @AfterEach
    void tearDown() {
        SecurityContextHolder.setContext(originalContext);
    }

    private void mockAuthentication(String email) {
        Authentication auth = mock(Authentication.class);
        when(auth.getName()).thenReturn(email);
        SecurityContext context = mock(SecurityContext.class);
        when(context.getAuthentication()).thenReturn(auth);
        SecurityContextHolder.setContext(context);
    }

    @Test
    void createAttendanceSession_ThrowsBadRequest_WhenFacultyDoesNotOwnAllocation() {
        // Arrange
        mockAuthentication("other_faculty@college.edu");
        
        AttendanceSessionRequest request = new AttendanceSessionRequest();
        request.setAllocationId(1L);
        request.setStartTime(java.time.LocalTime.of(9, 0));
        request.setEndTime(java.time.LocalTime.of(10, 0));

        SubjectAllocation allocation = new SubjectAllocation();
        Faculty allocationFaculty = new Faculty();
        allocationFaculty.setFacultyId(100L); // Allocation belongs to Faculty ID 100
        allocation.setFaculty(allocationFaculty);

        when(allocationRepository.findById(1L)).thenReturn(Optional.of(allocation));

        User currentUser = new User();
        currentUser.setRole(Role.FACULTY);
        currentUser.setUserId(2L);
        when(userRepository.findByEmail("other_faculty@college.edu")).thenReturn(Optional.of(currentUser));

        Faculty currentFaculty = new Faculty();
        currentFaculty.setFacultyId(200L); // Logged in Faculty ID is 200
        when(facultyRepository.findByUserUserId(2L)).thenReturn(Optional.of(currentFaculty));

        // Act & Assert
        assertThrows(BadRequestException.class, () -> sessionService.createAttendanceSession(request));
    }
}
