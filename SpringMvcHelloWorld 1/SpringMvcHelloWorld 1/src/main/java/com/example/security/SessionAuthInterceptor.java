package com.example.security;

import org.springframework.web.servlet.HandlerInterceptor;

import com.example.dto.UserDTO;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class SessionAuthInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request,
                             HttpServletResponse response,
                             Object handler) throws Exception {

        HttpSession session = request.getSession(false);

        // check if user exists in session
        UserDTO user = (session != null) ? (UserDTO) session.getAttribute("user") : null;
        String token = (session != null) ? (String) session.getAttribute("token") : null;

        if (user == null || token == null || !JwtUtil.validate(token)) {
            // redirect to login page
            response.sendRedirect(request.getContextPath() + "/login");
            return false;
        }

        return true;
    }
}