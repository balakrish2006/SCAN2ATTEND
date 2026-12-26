package com.scan2attend.entity;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonManagedReference;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.*;

import java.util.List;

@Entity
@Table(name = "students")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode(onlyExplicitlyIncluded = true)
@ToString(onlyExplicitlyIncluded = true)
public class Student {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "student_id")
    @EqualsAndHashCode.Include
    @ToString.Include
    private Long studentId;

    @NotBlank
    @Size(max = 30)
    @Column(name = "register_number", nullable = false, unique = true, length = 30)
    @ToString.Include
    private String registerNumber;

    @NotNull
    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id", nullable = false, unique = true)
    @JsonBackReference(value = "user-student")
    private User user;

    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "course_id", nullable = false)
    @JsonBackReference(value = "course-students")
    private Course course;

    @OneToMany(mappedBy = "student", fetch = FetchType.LAZY)
    @JsonManagedReference(value = "student-enrollments")
    private List<StudentSemesterEnrollment> enrollments;

    @OneToMany(mappedBy = "student", fetch = FetchType.LAZY)
    @JsonManagedReference(value = "student-records")
    private List<AttendanceRecord> attendanceRecords;
}
