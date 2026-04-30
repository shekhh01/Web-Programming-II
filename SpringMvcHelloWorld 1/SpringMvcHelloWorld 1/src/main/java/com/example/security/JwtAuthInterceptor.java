package com.example.security;

import org.springframework.web.servlet.HandlerInterceptor;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class JwtAuthInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request,
                             HttpServletResponse response,
                             Object handler) throws Exception {

        // Token can come from header OR request parameter
        String token = request.getHeader("Authorization");

        // fallback: allow ?token=xyz
        if (token == null || token.isEmpty()) {
            token = request.getParameter("token");
        }

        // remove "Bearer " if present
        if (token != null && token.startsWith("Bearer ")) {
            token = token.substring(7);
        }

        // validate using your JwtUtil
        if (token == null || !JwtUtil.validate(token)) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            response.getWriter().write("Invalid or missing JWT token");
            return false;
        }

        // optionally attach username to request
        String username = JwtUtil.extractUsername(token);
        request.setAttribute("username", username);

        return true;
    }
}