package com.scan2attend.entity;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.scan2attend.enums.AttendanceStatus;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.*;

import java.time.LocalDateTime;

@Entity
@Table(
    name = "attendance_records",
    uniqueConstraints = @UniqueConstraint(name = "uq_attendance_session_student", columnNames = {"session_id", "student_id"})
)
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode(onlyExplicitlyIncluded = true)
@ToString(onlyExplicitlyIncluded = true)
public class AttendanceRecord {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "attendance_id")
    @EqualsAndHashCode.Include
    @ToString.Include
    private Long attendanceId;

    @NotNull
    @Column(name = "attendance_time", nullable = false)
    @ToString.Include
    private LocalDateTime attendanceTime;

    @Builder.Default
    @Enumerated(EnumType.STRING)
    @Column(name = "status")
    @ToString.Include
    private AttendanceStatus status = AttendanceStatus.PRESENT;

    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "session_id", nullable = false)
    @JsonBackReference(value = "session-records")
    private AttendanceSession attendanceSession;

    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "student_id", nullable = false)
    @JsonBackReference(value = "student-records")
    private Student student;
}
