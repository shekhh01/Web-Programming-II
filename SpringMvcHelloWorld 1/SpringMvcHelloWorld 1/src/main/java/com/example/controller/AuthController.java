package com.example.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.example.dto.UserDTO;
import com.example.security.JwtUtil;
import com.example.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
public class AuthController {

    @Autowired
    private UserService userService;

    // =========================
    // LOGIN PAGE
    // =========================
    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    // =========================
    // REGISTER PAGE
    // =========================
    @GetMapping("/register")
    public String registerPage() {
        return "register";
    }

    // =========================
    // REGISTER USER
    // =========================
    @PostMapping("/register")
    public String register(@ModelAttribute UserDTO userDTO, Model model) {

        try {
            userService.register(userDTO);

            model.addAttribute("msg", "Registration successful. Please login.");
            return "login";

        } catch (Exception e) {
            e.printStackTrace(); // IMPORTANT for debugging

            model.addAttribute("error", "Registration failed: " + e.getMessage());
            return "register";
        }
    }

    // =========================
    // LOGIN USER
    // =========================
    @PostMapping("/login")
    public String login(@ModelAttribute UserDTO userDTO,
                        HttpSession session,
                        Model model) {

        try {
            UserDTO user = userService.login(userDTO);

            if (user == null) {
                model.addAttribute("error", "Invalid email or password");
                return "login";
            }

            session.setAttribute("user", user);
            session.setAttribute("token", JwtUtil.generateToken(user.getEmail()));

            return "redirect:/booking";

        } catch (Exception e) {
            e.printStackTrace();

            model.addAttribute("error", "Login error occurred");
            return "login";
        }
    }

    // =========================
    // LOGOUT
    // =========================
    @GetMapping("/logout")
    public String logout(HttpSession session) {

        session.invalidate();

        return "redirect:/index";
    }
}