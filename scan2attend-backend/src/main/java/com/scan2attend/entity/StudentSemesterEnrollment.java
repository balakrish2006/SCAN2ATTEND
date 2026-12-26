package com.scan2attend.entity;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.scan2attend.enums.EnrollmentStatus;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.*;

@Entity
@Table(
    name = "student_semester_enrollments",
    uniqueConstraints = @UniqueConstraint(name = "uq_enrollments_student_term", columnNames = {"student_id", "academic_year_id", "semester_id"})
)
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode(onlyExplicitlyIncluded = true)
@ToString(onlyExplicitlyIncluded = true)
public class StudentSemesterEnrollment {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "enrollment_id")
    @EqualsAndHashCode.Include
    @ToString.Include
    private Long enrollmentId;

    @Builder.Default
    @Enumerated(EnumType.STRING)
    @Column(name = "enrollment_status")
    @ToString.Include
    private EnrollmentStatus enrollmentStatus = EnrollmentStatus.ACTIVE;

    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "student_id", nullable = false)
    @JsonBackReference(value = "student-enrollments")
    private Student student;

    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "academic_year_id", nullable = false)
    @JsonBackReference(value = "academicyear-enrollments")
    private AcademicYear academicYear;

    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "semester_id", nullable = false)
    @JsonBackReference(value = "semester-enrollments")
    private Semester semester;

    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "section_id", nullable = false)
    @JsonBackReference(value = "section-enrollments")
    private Section section;
}
