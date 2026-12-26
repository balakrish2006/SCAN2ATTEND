package com.scan2attend.config;

import com.scan2attend.security.JwtAuthenticationEntryPoint;
import com.scan2attend.security.JwtAuthenticationFilter;
import com.scan2attend.security.JwtAuthenticationProvider;
import com.scan2attend.util.SecurityConstants;
import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.config.Customizer;
import org.springframework.security.config.annotation.authentication.configuration.AuthenticationConfiguration;
import org.springframework.security.config.annotation.method.configuration.EnableMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configurers.AbstractHttpConfigurer;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;
import org.springframework.web.cors.CorsConfiguration;
import org.springframework.web.cors.CorsConfigurationSource;
import org.springframework.web.cors.UrlBasedCorsConfigurationSource;
import org.springframework.http.HttpMethod;

import java.util.Arrays;
import java.util.Collections;

@Configuration
@EnableWebSecurity
@EnableMethodSecurity
@RequiredArgsConstructor
public class SecurityConfig {

    private final JwtAuthenticationFilter jwtAuthFilter;
    private final JwtAuthenticationEntryPoint unauthorizedHandler;
    private final JwtAuthenticationProvider authenticationProvider;

    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {
        http
                .csrf(AbstractHttpConfigurer::disable)
                .cors(cors -> cors.configurationSource(corsConfigurationSource()))
                .sessionManagement(session -> session.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
                .exceptionHandling(exception -> exception.authenticationEntryPoint(unauthorizedHandler))
                .authenticationProvider(authenticationProvider)
                .authorizeHttpRequests(auth -> auth
                        .requestMatchers(SecurityConstants.PUBLIC_URLS).permitAll()
                        .requestMatchers("/api/faculty/me").hasAnyRole("ADMIN", "FACULTY")
                        .requestMatchers("/api/students/me").hasAnyRole("ADMIN", "STUDENT")
                        .requestMatchers("/api/subject-allocations/my/active").hasRole("FACULTY")
                        .requestMatchers("/api/attendance-sessions/active", "/api/attendance-sessions/history", "/api/attendance-sessions/today", "/api/attendance-sessions/statistics").hasRole("FACULTY")
                        .requestMatchers(HttpMethod.POST, "/api/attendance-sessions").hasRole("FACULTY")
                        .requestMatchers("/api/attendance-sessions/*/close", "/api/attendance-sessions/*/qr").hasRole("FACULTY")
                        .requestMatchers("/api/attendance-sessions/*/attendance-count", "/api/attendance-sessions/allocation/*", "/api/attendance-sessions/*").hasAnyRole("FACULTY", "ADMIN")
                        .requestMatchers("/api/attendance-sessions/*/status").authenticated()
                        .requestMatchers("/api/attendance-sessions/faculty/**", "/api/attendance-sessions/academic-year/**").hasRole("ADMIN")
                        .requestMatchers("/api/student/dashboard/**").hasRole("STUDENT")
                        .requestMatchers("/api/faculty/dashboard/**").hasRole("FACULTY")
                        .requestMatchers("/api/reports/my", "/api/reports/my/subjects", "/api/reports/my/monthly").hasRole("STUDENT")
                        .requestMatchers("/api/reports/my/faculty").hasRole("FACULTY")
                        .requestMatchers("/api/reports/student/**").hasAnyRole("STUDENT", "ADMIN")
                        .requestMatchers("/api/reports/faculty/**").hasAnyRole("FACULTY", "ADMIN")
                        .requestMatchers("/api/reports/**").hasRole("ADMIN")
                        .requestMatchers("/api/admin/**", "/api/departments/**", "/api/courses/**", "/api/sections/**", "/api/semesters/**", "/api/academic-years/**", "/api/faculty/**", "/api/students/**", "/api/subjects/**", "/api/subject-allocations/**").hasRole("ADMIN")
                        .requestMatchers("/api/attendance-session/**").hasRole("FACULTY")
                        .requestMatchers("/api/attendance/session/*/summary").hasAnyRole("STUDENT", "FACULTY", "ADMIN")
                        .requestMatchers("/api/student/**", "/api/attendance/**").hasRole("STUDENT")

                        .anyRequest().authenticated()
                )
                .addFilterBefore(jwtAuthFilter, UsernamePasswordAuthenticationFilter.class);

        return http.build();
    }

    @Bean
    public CorsConfigurationSource corsConfigurationSource() {
        CorsConfiguration configuration = new CorsConfiguration();
        configuration.setAllowedOrigins(Collections.singletonList("*"));
        configuration.setAllowedMethods(Arrays.asList("GET", "POST", "PUT", "PATCH", "DELETE", "OPTIONS"));
        configuration.setAllowedHeaders(Arrays.asList("Authorization", "Content-Type", "Accept", "X-Requested-With"));
        configuration.setExposedHeaders(Collections.singletonList("Authorization"));
        UrlBasedCorsConfigurationSource source = new UrlBasedCorsConfigurationSource();
        source.registerCorsConfiguration("/**", configuration);
        return source;
    }



    @Bean
    public AuthenticationManager authenticationManager(AuthenticationConfiguration config) throws Exception {
        return config.getAuthenticationManager();
    }
}
