package com.example.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.example.model.User;
import com.example.service.UserService;

@Controller
public class UserController {

    @Autowired
    private UserService userService;

    // Show registration form inside modal
    @RequestMapping("/UserRegister")
    public String showRegistration(Model model) {
        model.addAttribute("user", new User());
        return "index"; 
    }

    // Process registration
    @PostMapping("/UserRegister")
    public String registerUser(@ModelAttribute("user") User user, Model model) {
        userService.registerUser(user);
        model.addAttribute("user", user);
        return "userSummary"; // after successful registration
    }
}