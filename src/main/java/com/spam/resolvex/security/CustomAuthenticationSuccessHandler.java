package com.spam.resolvex.security;

import java.io.IOException;

import org.springframework.security.core.Authentication;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;
import org.springframework.stereotype.Component;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@Component
public class CustomAuthenticationSuccessHandler
        implements AuthenticationSuccessHandler {

    @Override
    public void onAuthenticationSuccess(
            HttpServletRequest request,
            HttpServletResponse response,
            Authentication authentication)
            throws IOException, ServletException {

        String role = authentication.getAuthorities()
                .iterator()
                .next()
                .getAuthority();

        String contextPath = request.getContextPath();

        switch (role) {
            case "ROLE_CITIZEN":
                response.sendRedirect(
                    contextPath + "/citizen/dashboard");
                break;

            case "ROLE_DEPARTMENT_OFFICER":
                response.sendRedirect(
                    contextPath + "/officer/dashboard");
                break;

            case "ROLE_ADMIN":
                response.sendRedirect(
                    contextPath + "/admin/dashboard");
                break;

            default:
                response.sendRedirect(
                    contextPath + "/login?error");
        }
    }
}
