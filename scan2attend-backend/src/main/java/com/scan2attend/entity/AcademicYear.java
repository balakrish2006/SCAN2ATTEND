package com.scan2attend.entity;

import com.fasterxml.jackson.annotation.JsonManagedReference;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.*;

import java.util.List;

@Entity
@Table(
    name = "academic_years",
    uniqueConstraints = {
        @UniqueConstraint(name = "uq_academic_years_label", columnNames = {"label"}),
        @UniqueConstraint(name = "uq_academic_years_years", columnNames = {"start_year", "end_year"})
    }
)
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode(onlyExplicitlyIncluded = true)
@ToString(onlyExplicitlyIncluded = true)
public class AcademicYear {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "academic_year_id")
    @EqualsAndHashCode.Include
    @ToString.Include
    private Long academicYearId;

    @NotNull
    @Column(name = "start_year", nullable = false)
    @ToString.Include
    private Integer startYear;

    @NotNull
    @Column(name = "end_year", nullable = false)
    @ToString.Include
    private Integer endYear;

    @NotBlank
    @Size(max = 20)
    @Column(name = "label", nullable = false, length = 20)
    @ToString.Include
    private String label;

    @Builder.Default
    @Column(name = "is_current")
    private Boolean isCurrent = false;

    @OneToMany(mappedBy = "academicYear", fetch = FetchType.LAZY)
    @JsonManagedReference(value = "academicyear-enrollments")
    private List<StudentSemesterEnrollment> enrollments;

    @OneToMany(mappedBy = "academicYear", fetch = FetchType.LAZY)
    @JsonManagedReference(value = "academicyear-allocations")
    private List<SubjectAllocation> subjectAllocations;
}
