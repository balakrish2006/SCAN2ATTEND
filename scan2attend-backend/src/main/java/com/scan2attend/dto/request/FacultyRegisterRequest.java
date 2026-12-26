package com.scan2attend.dto.request;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class FacultyRegisterRequest {

    @NotNull(message = "User details are required")
    @Valid
    private UserRequest user;

    @NotNull(message = "Faculty details are required")
    @Valid
    private FacultyRequest faculty;
}
