package com.scan2attend.entity;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonManagedReference;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.*;

import java.util.List;

@Entity
@Table(name = "courses")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode(onlyExplicitlyIncluded = true)
@ToString(onlyExplicitlyIncluded = true)
public class Course {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "course_id")
    @EqualsAndHashCode.Include
    @ToString.Include
    private Long courseId;

    @NotBlank
    @Size(max = 100)
    @Column(name = "course_name", nullable = false, length = 100)
    @ToString.Include
    private String courseName;

    @NotBlank
    @Size(max = 20)
    @Column(name = "course_code", nullable = false, unique = true, length = 20)
    @ToString.Include
    private String courseCode;

    @NotNull
    @Min(1)
    @Max(12)
    @Column(name = "duration_semesters", nullable = false)
    @ToString.Include
    private Integer durationSemesters;

    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "department_id", nullable = false)
    @JsonBackReference(value = "department-courses")
    private Department department;

    @OneToMany(mappedBy = "course", fetch = FetchType.LAZY)
    @JsonManagedReference(value = "course-sections")
    private List<Section> sections;

    @OneToMany(mappedBy = "course", fetch = FetchType.LAZY)
    @JsonManagedReference(value = "course-students")
    private List<Student> students;

    @OneToMany(mappedBy = "course", fetch = FetchType.LAZY)
    @JsonManagedReference(value = "course-subjects")
    private List<Subject> subjects;
}
