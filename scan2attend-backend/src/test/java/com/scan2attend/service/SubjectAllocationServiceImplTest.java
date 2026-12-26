package com.scan2attend.service;

import com.scan2attend.dto.request.SubjectAllocationRequest;
import com.scan2attend.dto.response.SubjectAllocationResponse;
import com.scan2attend.entity.*;
import com.scan2attend.exception.BadRequestException;
import com.scan2attend.mapper.SubjectAllocationMapper;
import com.scan2attend.repository.*;
import com.scan2attend.service.impl.SubjectAllocationServiceImpl;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class SubjectAllocationServiceImplTest {

    @Mock
    private SubjectAllocationRepository allocationRepository;
    @Mock
    private SubjectRepository subjectRepository;
    @Mock
    private FacultyRepository facultyRepository;
    @Mock
    private AcademicYearRepository academicYearRepository;
    @Mock
    private SectionRepository sectionRepository;
    @Mock
    private AttendanceSessionRepository attendanceSessionRepository;
    @Mock
    private SubjectAllocationMapper allocationMapper;

    @InjectMocks
    private SubjectAllocationServiceImpl allocationService;

    @Test
    void createSubjectAllocation_Success() {
        SubjectAllocationRequest request = new SubjectAllocationRequest(1L, 2L, 3L, 4L);
        
        when(allocationRepository.existsBySubjectSubjectIdAndAcademicYearAcademicYearIdAndSectionSectionId(
                1L, 3L, 4L)).thenReturn(false);
                
        Subject subject = new Subject();
        Faculty faculty = new Faculty();
        AcademicYear academicYear = new AcademicYear();
        Section section = new Section();
        
        when(subjectRepository.findById(1L)).thenReturn(Optional.of(subject));
        when(facultyRepository.findById(2L)).thenReturn(Optional.of(faculty));
        when(academicYearRepository.findById(3L)).thenReturn(Optional.of(academicYear));
        when(sectionRepository.findById(4L)).thenReturn(Optional.of(section));
        
        SubjectAllocation entity = new SubjectAllocation();
        when(allocationMapper.toEntity(request)).thenReturn(entity);
        when(allocationRepository.save(entity)).thenReturn(entity);
        
        SubjectAllocationResponse response = new SubjectAllocationResponse();
        when(allocationMapper.toResponse(entity)).thenReturn(response);

        SubjectAllocationResponse result = allocationService.createSubjectAllocation(request);
        assertNotNull(result);
        verify(allocationRepository, times(1)).save(entity);
    }

    @Test
    void createSubjectAllocation_ThrowsDuplicateException() {
        SubjectAllocationRequest request = new SubjectAllocationRequest(1L, 2L, 3L, 4L);
        
        when(allocationRepository.existsBySubjectSubjectIdAndAcademicYearAcademicYearIdAndSectionSectionId(
                1L, 3L, 4L)).thenReturn(true);

        assertThrows(BadRequestException.class, () -> allocationService.createSubjectAllocation(request));
        verify(allocationRepository, never()).save(any());
    }

    @Test
    void updateSubjectAllocation_Success() {
        Long id = 10L;
        SubjectAllocationRequest request = new SubjectAllocationRequest(1L, 2L, 3L, 4L);
        
        SubjectAllocation existingAllocation = new SubjectAllocation();
        existingAllocation.setAllocationId(id);
        
        when(allocationRepository.findById(id)).thenReturn(Optional.of(existingAllocation));
        when(allocationRepository.findBySubjectSubjectIdAndAcademicYearAcademicYearIdAndSectionSectionId(
                1L, 3L, 4L)).thenReturn(Optional.empty());
                
        Subject subject = new Subject();
        Faculty faculty = new Faculty();
        AcademicYear academicYear = new AcademicYear();
        Section section = new Section();
        
        when(subjectRepository.findById(1L)).thenReturn(Optional.of(subject));
        when(facultyRepository.findById(2L)).thenReturn(Optional.of(faculty));
        when(academicYearRepository.findById(3L)).thenReturn(Optional.of(academicYear));
        when(sectionRepository.findById(4L)).thenReturn(Optional.of(section));
        when(allocationRepository.save(existingAllocation)).thenReturn(existingAllocation);

        allocationService.updateSubjectAllocation(id, request);
        verify(allocationRepository, times(1)).save(existingAllocation);
    }

    @Test
    void deleteSubjectAllocation_Success_NoSessions() {
        Long id = 10L;
        SubjectAllocation allocation = new SubjectAllocation();
        
        when(allocationRepository.findById(id)).thenReturn(Optional.of(allocation));
        when(attendanceSessionRepository.existsBySubjectAllocationAllocationId(id)).thenReturn(false);

        allocationService.deleteSubjectAllocation(id);
        verify(allocationRepository, times(1)).delete(allocation);
    }

    @Test
    void deleteSubjectAllocation_ThrowsBadRequest_WhenSessionsExist() {
        Long id = 10L;
        SubjectAllocation allocation = new SubjectAllocation();
        
        when(allocationRepository.findById(id)).thenReturn(Optional.of(allocation));
        when(attendanceSessionRepository.existsBySubjectAllocationAllocationId(id)).thenReturn(true);

        assertThrows(BadRequestException.class, () -> allocationService.deleteSubjectAllocation(id));
        verify(allocationRepository, never()).delete(any());
    }
}
