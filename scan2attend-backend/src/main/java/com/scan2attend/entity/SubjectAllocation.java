package com.scan2attend.entity;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonManagedReference;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.*;

import java.util.List;

@Entity
@Table(
    name = "subject_allocations",
    uniqueConstraints = @UniqueConstraint(name = "uq_allocations_subject_term_section", columnNames = {"subject_id", "academic_year_id", "section_id"})
)
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode(onlyExplicitlyIncluded = true)
@ToString(onlyExplicitlyIncluded = true)
public class SubjectAllocation {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "allocation_id")
    @EqualsAndHashCode.Include
    @ToString.Include
    private Long allocationId;

    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "subject_id", nullable = false)
    @JsonBackReference(value = "subject-allocations")
    private Subject subject;

    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "faculty_id", nullable = false)
    @JsonBackReference(value = "faculty-allocations")
    private Faculty faculty;

    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "academic_year_id", nullable = false)
    @JsonBackReference(value = "academicyear-allocations")
    private AcademicYear academicYear;

    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "section_id", nullable = false)
    @JsonBackReference(value = "section-allocations")
    private Section section;

    @OneToMany(mappedBy = "subjectAllocation", fetch = FetchType.LAZY)
    @JsonManagedReference(value = "allocation-sessions")
    private List<AttendanceSession> attendanceSessions;
}
