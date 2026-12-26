package com.scan2attend.mapper;

import com.scan2attend.dto.response.AttendanceResponse;
import com.scan2attend.entity.AttendanceRecord;
import org.springframework.stereotype.Component;

@Component
public class AttendanceMapper {

    public AttendanceResponse toResponse(AttendanceRecord record) {
        if (record == null) return null;

        String studentName = "";
        String registerNumber = "";
        String courseName = "";
        String sectionName = "";
        String semesterName = "";
        String academicYearLabel = "";
        String facultyName = "";
        String subjectCode = "";
        String subjectName = "";

        if (record.getStudent() != null) {
            registerNumber = record.getStudent().getRegisterNumber();
            if (record.getStudent().getUser() != null) {
                studentName = record.getStudent().getUser().getFirstName() + " " +
                        (record.getStudent().getUser().getLastName() != null ? record.getStudent().getUser().getLastName() : "");
                studentName = studentName.trim();
            }
            if (record.getStudent().getCourse() != null) {
                courseName = record.getStudent().getCourse().getCourseName();
            }
        }

        if (record.getAttendanceSession() != null) {
            if (record.getAttendanceSession().getSubjectAllocation() != null) {
                if (record.getAttendanceSession().getSubjectAllocation().getSection() != null) {
                    sectionName = record.getAttendanceSession().getSubjectAllocation().getSection().getSectionName();
                }
                if (record.getAttendanceSession().getSubjectAllocation().getAcademicYear() != null) {
                    academicYearLabel = record.getAttendanceSession().getSubjectAllocation().getAcademicYear().getLabel();
                }
                if (record.getAttendanceSession().getSubjectAllocation().getSubject() != null) {
                    subjectCode = record.getAttendanceSession().getSubjectAllocation().getSubject().getSubjectCode();
                    subjectName = record.getAttendanceSession().getSubjectAllocation().getSubject().getSubjectName();
                    if (record.getAttendanceSession().getSubjectAllocation().getSubject().getSemester() != null) {
                        semesterName = record.getAttendanceSession().getSubjectAllocation().getSubject().getSemester().getSemesterLabel();
                    }
                }
                if (record.getAttendanceSession().getSubjectAllocation().getFaculty() != null &&
                        record.getAttendanceSession().getSubjectAllocation().getFaculty().getUser() != null) {
                    facultyName = record.getAttendanceSession().getSubjectAllocation().getFaculty().getUser().getFirstName() + " " +
                            (record.getAttendanceSession().getSubjectAllocation().getFaculty().getUser().getLastName() != null ?
                                    record.getAttendanceSession().getSubjectAllocation().getFaculty().getUser().getLastName() : "");
                    facultyName = facultyName.trim();
                }
            }
        }

        return AttendanceResponse.builder()
                .attendanceId(record.getAttendanceId())
                .sessionId(record.getAttendanceSession() != null ? record.getAttendanceSession().getSessionId() : null)
                .studentId(record.getStudent() != null ? record.getStudent().getStudentId() : null)
                .studentName(studentName)
                .registerNumber(registerNumber)
                .courseName(courseName)
                .sectionName(sectionName)
                .semesterName(semesterName)
                .academicYearLabel(academicYearLabel)
                .facultyName(facultyName)
                .subjectCode(subjectCode)
                .subjectName(subjectName)
                .attendanceTime(record.getAttendanceTime())
                .status(record.getStatus())
                .remark(null) // or map record level remark if any exists, but entity has no remark column; we can keep it null or set default
                .build();
    }
}
