package com.scan2attend.entity;

import com.fasterxml.jackson.annotation.JsonManagedReference;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.*;

import java.util.List;

@Entity
@Table(name = "departments")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode(onlyExplicitlyIncluded = true)
@ToString(onlyExplicitlyIncluded = true)
public class Department {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "department_id")
    @EqualsAndHashCode.Include
    @ToString.Include
    private Long departmentId;

    @NotBlank
    @Size(max = 100)
    @Column(name = "department_name", nullable = false, unique = true, length = 100)
    @ToString.Include
    private String departmentName;

    @NotBlank
    @Size(max = 20)
    @Column(name = "department_code", nullable = false, unique = true, length = 20)
    @ToString.Include
    private String departmentCode;

    @OneToMany(mappedBy = "department", fetch = FetchType.LAZY)
    @JsonManagedReference(value = "department-courses")
    private List<Course> courses;

    @OneToMany(mappedBy = "department", fetch = FetchType.LAZY)
    @JsonManagedReference(value = "department-faculty")
    private List<Faculty> faculty;
}
