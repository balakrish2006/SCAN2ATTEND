package com.scan2attend.exception;

import lombok.extern.slf4j.Slf4j;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.http.converter.HttpMessageNotReadableException;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.core.AuthenticationException;
import org.springframework.validation.FieldError;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.ConstraintViolation;
import jakarta.validation.ConstraintViolationException;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@RestControllerAdvice
@Slf4j
public class GlobalExceptionHandler {

    @ExceptionHandler(ResourceNotFoundException.class)
    public ResponseEntity<ApiErrorResponse> handleResourceNotFoundException(ResourceNotFoundException ex, HttpServletRequest request) {
        String requestId = generateRequestId();
        log.warn("[{}] ResourceNotFoundException: {}", requestId, ex.getMessage());
        ApiErrorResponse response = buildErrorResponse(HttpStatus.NOT_FOUND, ex.getMessage(), request, requestId, new ArrayList<>());
        return new ResponseEntity<>(response, HttpStatus.NOT_FOUND);
    }

    @ExceptionHandler(BadRequestException.class)
    public ResponseEntity<ApiErrorResponse> handleBadRequestException(BadRequestException ex, HttpServletRequest request) {
        String requestId = generateRequestId();
        log.warn("[{}] BadRequestException: {}", requestId, ex.getMessage());
        ApiErrorResponse response = buildErrorResponse(HttpStatus.BAD_REQUEST, ex.getMessage(), request, requestId, new ArrayList<>());
        return new ResponseEntity<>(response, HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseEntity<ApiErrorResponse> handleMethodArgumentNotValidException(MethodArgumentNotValidException ex, HttpServletRequest request) {
        String requestId = generateRequestId();
        List<String> errors = ex.getBindingResult().getFieldErrors().stream()
                .map(FieldError::getDefaultMessage)
                .collect(Collectors.toList());

        log.warn("[{}] MethodArgumentNotValidException: Validation failed with {} errors", requestId, errors.size());
        ApiErrorResponse response = buildErrorResponse(HttpStatus.BAD_REQUEST, "One or more fields are invalid.", request, requestId, errors);
        return new ResponseEntity<>(response, HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(ConstraintViolationException.class)
    public ResponseEntity<ApiErrorResponse> handleConstraintViolationException(ConstraintViolationException ex, HttpServletRequest request) {
        String requestId = generateRequestId();
        List<String> errors = ex.getConstraintViolations().stream()
                .map(ConstraintViolation::getMessage)
                .collect(Collectors.toList());

        log.warn("[{}] ConstraintViolationException: Constraint violation failed with {} errors", requestId, errors.size());
        ApiErrorResponse response = buildErrorResponse(HttpStatus.BAD_REQUEST, "Validation failed.", request, requestId, errors);
        return new ResponseEntity<>(response, HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(HttpMessageNotReadableException.class)
    public ResponseEntity<ApiErrorResponse> handleHttpMessageNotReadableException(HttpMessageNotReadableException ex, HttpServletRequest request) {
        String requestId = generateRequestId();
        log.warn("[{}] HttpMessageNotReadableException: Malformed JSON request payload", requestId);
        ApiErrorResponse response = buildErrorResponse(HttpStatus.BAD_REQUEST, "Malformed JSON request payload.", request, requestId, new ArrayList<>());
        return new ResponseEntity<>(response, HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(DataIntegrityViolationException.class)
    public ResponseEntity<ApiErrorResponse> handleDataIntegrityViolationException(DataIntegrityViolationException ex, HttpServletRequest request) {
        String requestId = generateRequestId();
        log.warn("[{}] DataIntegrityViolationException: Database integrity constraint violation", requestId);
        
        String rootMsg = ex.getRootCause() != null ? ex.getRootCause().getMessage() : ex.getMessage();
        String displayMsg = "A database conflict occurred.";
        if (rootMsg != null) {
            if (rootMsg.contains("Duplicate entry")) {
                if (rootMsg.contains("uq_users_email")) {
                    displayMsg = "Email already registered";
                } else if (rootMsg.contains("uq_users_phone")) {
                    displayMsg = "Phone number already registered";
                } else if (rootMsg.contains("uq_faculty_employee")) {
                    displayMsg = "Employee ID already registered";
                } else if (rootMsg.contains("uq_students_register")) {
                    displayMsg = "Register number already registered";
                } else {
                    displayMsg = "Entity already exists. Conflict detected.";
                }
            }
        }

        ApiErrorResponse response = buildErrorResponse(HttpStatus.CONFLICT, displayMsg, request, requestId, new ArrayList<>());
        return new ResponseEntity<>(response, HttpStatus.CONFLICT);
    }

    @ExceptionHandler(AccessDeniedException.class)
    public ResponseEntity<ApiErrorResponse> handleAccessDeniedException(AccessDeniedException ex, HttpServletRequest request) {
        String requestId = generateRequestId();
        log.warn("[{}] AccessDeniedException: User lacks required authorization", requestId);
        ApiErrorResponse response = buildErrorResponse(HttpStatus.FORBIDDEN, "Access Denied. You do not have permission to access this resource.", request, requestId, new ArrayList<>());
        return new ResponseEntity<>(response, HttpStatus.FORBIDDEN);
    }

    @ExceptionHandler(AuthenticationException.class)
    public ResponseEntity<ApiErrorResponse> handleAuthenticationException(AuthenticationException ex, HttpServletRequest request) {
        String requestId = generateRequestId();
        log.warn("[{}] AuthenticationException: User authentication failed", requestId);
        ApiErrorResponse response = buildErrorResponse(HttpStatus.UNAUTHORIZED, "Unauthorized. Authentication failed.", request, requestId, new ArrayList<>());
        return new ResponseEntity<>(response, HttpStatus.UNAUTHORIZED);
    }

    @ExceptionHandler(Exception.class)
    public ResponseEntity<ApiErrorResponse> handleGenericException(Exception ex, HttpServletRequest request) {
        String requestId = generateRequestId();
        log.error("[{}] Unexpected Exception: ", requestId, ex);
        ApiErrorResponse response = buildErrorResponse(HttpStatus.INTERNAL_SERVER_ERROR, "An unexpected error occurred.", request, requestId, new ArrayList<>());
        return new ResponseEntity<>(response, HttpStatus.INTERNAL_SERVER_ERROR);
    }

    private ApiErrorResponse buildErrorResponse(HttpStatus status, String message, HttpServletRequest request, String requestId, List<String> errors) {
        return ApiErrorResponse.builder()
                .timestamp(LocalDateTime.now())
                .status(status.value())
                .error(status.getReasonPhrase())
                .message(message)
                .path(request.getRequestURI())
                .requestId(requestId)
                .errors(errors)
                .build();
    }

    private String generateRequestId() {
        return "REQ-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
    }
}
