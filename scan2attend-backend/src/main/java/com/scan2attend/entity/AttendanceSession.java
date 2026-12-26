package com.scan2attend.entity;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonManagedReference;
import com.scan2attend.enums.SessionStatus;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.*;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;

@Entity
@Table(name = "attendance_sessions")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@EqualsAndHashCode(onlyExplicitlyIncluded = true)
@ToString(onlyExplicitlyIncluded = true)
public class AttendanceSession {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "session_id")
    @EqualsAndHashCode.Include
    @ToString.Include
    private Long sessionId;

    @NotNull
    @Column(name = "session_date", nullable = false)
    @ToString.Include
    private LocalDate sessionDate;

    @NotNull
    @Column(name = "start_time", nullable = false)
    @ToString.Include
    private LocalTime startTime;

    @NotNull
    @Column(name = "end_time", nullable = false)
    @ToString.Include
    private LocalTime endTime;

    @NotBlank
    @Size(max = 255)
    @Column(name = "qr_token", nullable = false, unique = true, length = 255)
    @ToString.Include
    private String qrToken;

    @NotNull
    @Column(name = "expiry_time", nullable = false)
    @ToString.Include
    private LocalDateTime expiryTime;

    @Builder.Default
    @Enumerated(EnumType.STRING)
    @Column(name = "status")
    @ToString.Include
    private SessionStatus status = SessionStatus.OPEN;

    @NotNull
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "allocation_id", nullable = false)
    @JsonBackReference(value = "allocation-sessions")
    private SubjectAllocation subjectAllocation;

    @OneToMany(mappedBy = "attendanceSession", fetch = FetchType.LAZY)
    @JsonManagedReference(value = "session-records")
    private List<AttendanceRecord> attendanceRecords;
}
