package com.scan2attend.util;

public final class SecurityConstants {
    
    private SecurityConstants() {
        // Prevent instantiation
    }

    public static final String[] PUBLIC_URLS = {
            "/api/auth/login",
            "/api/auth/register",
            "/swagger-ui/**",
            "/v3/api-docs/**",
            "/error"
    };
}
