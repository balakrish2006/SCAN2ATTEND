package com.scan2attend.entity;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonManagedReference;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.*;

import java.util.List;

@Entity
@Table(name = "faculty")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode(onlyExplicitlyIncluded = true)
@ToString(onlyExplicitlyIncluded = true)
public class Faculty {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "faculty_id")
    @EqualsAndHashCode.Include
    @ToString.Include
    private Long facultyId;

    @NotBlank
    @Size(max = 30)
    @Column(name = "employee_id", nullable = false, unique = true, length = 30)
    @ToString.Include
    private String employeeId;

    @Size(max = 50)
    @Column(name = "designation", length = 50)
    @ToString.Include
    private String designation;

    @NotNull
    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id", nullable = false, unique = true)
    @JsonBackReference(value = "user-faculty")
    private User user;

    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "department_id", nullable = false)
    @JsonBackReference(value = "department-faculty")
    private Department department;

    @OneToMany(mappedBy = "faculty", fetch = FetchType.LAZY)
    @JsonManagedReference(value = "faculty-allocations")
    private List<SubjectAllocation> subjectAllocations;
}
