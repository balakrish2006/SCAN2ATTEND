package com.scan2attend.entity;

import com.fasterxml.jackson.annotation.JsonManagedReference;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.*;

import java.util.List;

@Entity
@Table(name = "semesters")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode(onlyExplicitlyIncluded = true)
@ToString(onlyExplicitlyIncluded = true)
public class Semester {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "semester_id")
    @EqualsAndHashCode.Include
    @ToString.Include
    private Long semesterId;

    @NotNull
    @Min(1)
    @Max(12)
    @Column(name = "semester_number", nullable = false, unique = true)
    @ToString.Include
    private Integer semesterNumber;

    @NotBlank
    @Size(max = 20)
    @Column(name = "semester_label", nullable = false, length = 20)
    @ToString.Include
    private String semesterLabel;

    @OneToMany(mappedBy = "semester", fetch = FetchType.LAZY)
    @JsonManagedReference(value = "semester-enrollments")
    private List<StudentSemesterEnrollment> enrollments;

    @OneToMany(mappedBy = "semester", fetch = FetchType.LAZY)
    @JsonManagedReference(value = "semester-subjects")
    private List<Subject> subjects;
}
