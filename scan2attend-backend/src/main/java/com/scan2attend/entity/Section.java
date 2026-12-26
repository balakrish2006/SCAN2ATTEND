package com.scan2attend.entity;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonManagedReference;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.*;

import java.util.List;

@Entity
@Table(
    name = "sections",
    uniqueConstraints = @UniqueConstraint(name = "uq_sections_course_section", columnNames = {"course_id", "section_name"})
)
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode(onlyExplicitlyIncluded = true)
@ToString(onlyExplicitlyIncluded = true)
public class Section {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "section_id")
    @EqualsAndHashCode.Include
    @ToString.Include
    private Long sectionId;

    @NotBlank
    @Size(max = 10)
    @Column(name = "section_name", nullable = false, length = 10)
    @ToString.Include
    private String sectionName;

    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "course_id", nullable = false)
    @JsonBackReference(value = "course-sections")
    private Course course;

    @OneToMany(mappedBy = "section", fetch = FetchType.LAZY)
    @JsonManagedReference(value = "section-enrollments")
    private List<StudentSemesterEnrollment> enrollments;

    @OneToMany(mappedBy = "section", fetch = FetchType.LAZY)
    @JsonManagedReference(value = "section-allocations")
    private List<SubjectAllocation> subjectAllocations;
}
