package com.scan2attend.service;

import com.scan2attend.entity.Faculty;
import com.scan2attend.entity.User;
import com.scan2attend.exception.BadRequestException;
import com.scan2attend.repository.FacultyRepository;
import com.scan2attend.repository.SubjectAllocationRepository;
import com.scan2attend.repository.UserRepository;
import com.scan2attend.service.impl.FacultyServiceImpl;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class FacultyServiceImplTest {

    @Mock
    private FacultyRepository facultyRepository;

    @Mock
    private UserRepository userRepository;

    @Mock
    private SubjectAllocationRepository subjectAllocationRepository;

    @InjectMocks
    private FacultyServiceImpl facultyService;

    @Test
    void deleteFaculty_Success_NoAllocations() {
        // Arrange
        Long id = 1L;
        User user = new User();
        user.setUserId(10L);

        Faculty faculty = new Faculty();
        faculty.setFacultyId(id);
        faculty.setUser(user);

        when(facultyRepository.findById(id)).thenReturn(Optional.of(faculty));
        when(subjectAllocationRepository.existsByFacultyFacultyId(id)).thenReturn(false);

        // Act
        facultyService.deleteFaculty(id);

        // Assert
        verify(facultyRepository, times(1)).delete(faculty);
        verify(userRepository, times(1)).delete(user);
    }

    @Test
    void deleteFaculty_ThrowsBadRequest_WhenAllocationsExist() {
        // Arrange
        Long id = 1L;
        Faculty faculty = new Faculty();
        faculty.setFacultyId(id);

        when(facultyRepository.findById(id)).thenReturn(Optional.of(faculty));
        when(subjectAllocationRepository.existsByFacultyFacultyId(id)).thenReturn(true);

        // Act & Assert
        assertThrows(BadRequestException.class, () -> facultyService.deleteFaculty(id));
        verify(facultyRepository, never()).delete(any());
        verify(userRepository, never()).delete(any());
    }
}
