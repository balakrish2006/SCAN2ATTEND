package com.scan2attend.entity;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonManagedReference;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.*;

import java.util.List;

@Entity
@Table(name = "subjects")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode(onlyExplicitlyIncluded = true)
@ToString(onlyExplicitlyIncluded = true)
public class Subject {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "subject_id")
    @EqualsAndHashCode.Include
    @ToString.Include
    private Long subjectId;

    @NotBlank
    @Size(max = 100)
    @Column(name = "subject_name", nullable = false, length = 100)
    @ToString.Include
    private String subjectName;

    @NotBlank
    @Size(max = 20)
    @Column(name = "subject_code", nullable = false, unique = true, length = 20)
    @ToString.Include
    private String subjectCode;

    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "course_id", nullable = false)
    @JsonBackReference(value = "course-subjects")
    private Course course;

    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "semester_id", nullable = false)
    @JsonBackReference(value = "semester-subjects")
    private Semester semester;

    @OneToMany(mappedBy = "subject", fetch = FetchType.LAZY)
    @JsonManagedReference(value = "subject-allocations")
    private List<SubjectAllocation> subjectAllocations;
}
