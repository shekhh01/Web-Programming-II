package com.example.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import com.example.dto.BookingDTO;
import com.example.dto.UserDTO;
import com.example.service.BookingService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class UserController {

    @Autowired
    private BookingService bookingService;

    // =========================
    // INDEX PAGE
    // =========================
    @GetMapping("/index")
    public String index() {
        return "index";
    }

    // =========================
    // HOME PAGE
    // =========================
    @GetMapping("/home")
    public String home() {
        return "index";
    }

    // =========================
    // BOOKING PAGE (PROTECTED)
    // =========================
    @GetMapping("/booking")
    public String bookingPage(HttpSession session) {

        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }

        return "booking";
    }

    // =========================
    // CREATE BOOKING
    // =========================
    @PostMapping("/booking")
    public String createBooking(@ModelAttribute BookingDTO bookingDTO,
                                @RequestParam(value = "image", required = false) MultipartFile image,
                                HttpSession session,
                                HttpServletRequest request) {

        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }

        UserDTO user = (UserDTO) session.getAttribute("user");
        bookingDTO.setUserId(user.getId());

        String uploadDir = request.getServletContext().getRealPath("/uploads/");
        bookingService.saveBooking(bookingDTO, image, uploadDir);

        session.setAttribute("latestBooking", bookingDTO);

        return "redirect:/success";
    }

    // =========================
    // SUCCESS PAGE
    // =========================
    @GetMapping("/success")
    public String successPage(HttpSession session) {

        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }

        return "success";
    }
}