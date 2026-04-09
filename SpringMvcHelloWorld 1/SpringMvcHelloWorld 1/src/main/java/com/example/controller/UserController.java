package com.example.controller;

import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.FieldError;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.example.model.Employee;
import com.example.model.User;
import com.example.service.EmployeeService;
import com.example.service.UserService;

import jakarta.validation.Valid;

@Controller
public class UserController {

    private final EmployeeService employeeService;
    private final UserService userService;

    private static final Logger logger = LoggerFactory.getLogger(UserController.class);

    public UserController(EmployeeService employeeService, UserService userService) {
        this.employeeService = employeeService;
        this.userService = userService;
    }

    // ==================== JSP VIEW ====================

    // Entry point: redirect /userform to employeeForm.jsp
    @GetMapping("/userform")
    public String openUserForm() {
        return "redirect:/user-register";
    }

    // Show employee form
    @GetMapping("/user-register")
    public String showRegistrationPage() {
        return "employeeForm";
    }

    // Show summary page after successful registration
    @GetMapping("/user-register/summary")
    public String showSummary(@RequestParam String name,
                              @RequestParam String email,
                              @RequestParam String contactNumber,
                              @RequestParam String position,
                              Model model) {

        model.addAttribute("employee",
                new Employee(name, email, contactNumber, position));

        return "employeeSummary";
    }

    // ==================== FORM SUBMISSION ====================

    // Submit employee form (normal JSP form submit)
    @PostMapping("/user-register")
    public String registerEmployee(@Valid @ModelAttribute("employee") Employee employee,
                                   BindingResult bindingResult,
                                   Model model) {

        if (bindingResult.hasErrors()) {
            // Return back to form with errors
            return "employeeForm";
        }

        try {
            Employee savedEmployee = employeeService.registerEmployee(
                    employee.getName(),
                    employee.getEmail(),
                    employee.getContactNumber(),
                    employee.getPosition()
            );

            // Redirect to summary with query params
            return "redirect:/user-register/summary"
                    + "?name=" + URLEncoder.encode(savedEmployee.getName(), StandardCharsets.UTF_8)
                    + "&email=" + URLEncoder.encode(savedEmployee.getEmail(), StandardCharsets.UTF_8)
                    + "&contactNumber=" + URLEncoder.encode(savedEmployee.getContactNumber(), StandardCharsets.UTF_8)
                    + "&position=" + URLEncoder.encode(savedEmployee.getPosition(), StandardCharsets.UTF_8);

        } catch (Exception e) {
            logger.error("Error saving employee: {}", e.getMessage(), e);
            model.addAttribute("errorMessage", "Database error while saving employee.");
            return "employeeForm";
        }
    }

    // ==================== AJAX EMPLOYEE REGISTER ====================

    @PostMapping("/user-register/ajax")
    @ResponseBody
    public ResponseEntity<?> registerEmployeeAjax(@Valid @RequestBody Employee employee,
                                                  BindingResult bindingResult) {

        if (bindingResult.hasErrors()) {
            return buildErrorResponse(bindingResult);
        }

        try {
            Employee savedEmployee = employeeService.registerEmployee(
                    employee.getName(),
                    employee.getEmail(),
                    employee.getContactNumber(),
                    employee.getPosition()
            );

            String redirectUrl = "/user-register/summary"
                    + "?name=" + URLEncoder.encode(savedEmployee.getName(), StandardCharsets.UTF_8)
                    + "&email=" + URLEncoder.encode(savedEmployee.getEmail(), StandardCharsets.UTF_8)
                    + "&contactNumber=" + URLEncoder.encode(savedEmployee.getContactNumber(), StandardCharsets.UTF_8)
                    + "&position=" + URLEncoder.encode(savedEmployee.getPosition(), StandardCharsets.UTF_8);

            Map<String, Object> response = new HashMap<>();
            response.put("status", "success");
            response.put("employee", savedEmployee);
            response.put("redirectUrl", redirectUrl);

            logger.info("Employee registered: {}", savedEmployee);
            logger.info("Redirect URL: {}", redirectUrl);

            return ResponseEntity.ok(response);

        } catch (Exception e) {
            logger.error("Error saving employee: {}", e.getMessage(), e);
            return ResponseEntity.status(500).body(Map.of(
                    "status", "error",
                    "message", "Database error while saving employee."
            ));
        }
    }

    // ==================== USER REST API ====================

    @PostMapping("/api/users")
    @ResponseBody
    public ResponseEntity<?> createUser(@Valid @RequestBody User user,
                                        BindingResult bindingResult) {

        if (bindingResult.hasErrors()) return buildErrorResponse(bindingResult);

        try {
            User registeredUser = userService.registerUser(
                    user.getFullName(),
                    user.getEmail(),
                    user.getUsername(),
                    user.getPassword()
            );

            return ResponseEntity.ok(Map.of(
                    "status", "success",
                    "message", "User registered successfully",
                    "user", registeredUser
            ));

        } catch (Exception e) {
            logger.error("Error creating user: {}", e.getMessage(), e);
            return ResponseEntity.status(500).body(Map.of(
                    "status", "error",
                    "message", "Database error while creating user."
            ));
        }
    }

    @GetMapping("/api/users")
    @ResponseBody
    public ResponseEntity<?> getAllUsers() {
        try {
            List<User> users = userService.getAllUsers();
            return ResponseEntity.ok(Map.of(
                    "status", "success",
                    "count", users.size(),
                    "users", users
            ));
        } catch (Exception e) {
            logger.error("Error fetching users: {}", e.getMessage(), e);
            return ResponseEntity.status(500).body(Map.of(
                    "status", "error",
                    "message", "Database error while fetching users."
            ));
        }
    }

    @GetMapping("/api/users/{id}")
    @ResponseBody
    public ResponseEntity<?> getUserById(@PathVariable Long id) {
        try {
            User user = userService.getUserById(id);
            if (user == null) return ResponseEntity.status(404).body(Map.of(
                    "status", "error",
                    "message", "User not found: " + id
            ));

            return ResponseEntity.ok(Map.of(
                    "status", "success",
                    "user", user
            ));

        } catch (Exception e) {
            logger.error("Error fetching user: {}", e.getMessage(), e);
            return ResponseEntity.status(500).body(Map.of(
                    "status", "error",
                    "message", "Database error."
            ));
        }
    }

    @PutMapping("/api/users/{id}")
    @ResponseBody
    public ResponseEntity<?> updateUser(@PathVariable Long id,
                                        @Valid @RequestBody User user,
                                        BindingResult bindingResult) {

        if (bindingResult.hasErrors()) return buildErrorResponse(bindingResult);

        try {
            User updatedUser = userService.updateUser(id, user);
            if (updatedUser == null) return ResponseEntity.status(404).body(Map.of(
                    "status", "error",
                    "message", "User not found: " + id
            ));

            return ResponseEntity.ok(Map.of(
                    "status", "success",
                    "message", "User updated successfully",
                    "user", updatedUser
            ));

        } catch (Exception e) {
            logger.error("Error updating user: {}", e.getMessage(), e);
            return ResponseEntity.status(500).body(Map.of(
                    "status", "error",
                    "message", "Database error."
            ));
        }
    }

    @DeleteMapping("/api/users/{id}")
    @ResponseBody
    public ResponseEntity<?> deleteUser(@PathVariable Long id) {
        try {
            boolean deleted = userService.deleteUser(id);
            if (!deleted) return ResponseEntity.status(404).body(Map.of(
                    "status", "error",
                    "message", "User not found: " + id
            ));

            return ResponseEntity.ok(Map.of(
                    "status", "success",
                    "message", "User deleted successfully"
            ));
        } catch (Exception e) {
            logger.error("Error deleting user: {}", e.getMessage(), e);
            return ResponseEntity.status(500).body(Map.of(
                    "status", "error",
                    "message", "Database error."
            ));
        }
    }

    // ==================== COMMON ERROR HANDLER ====================

    private ResponseEntity<?> buildErrorResponse(BindingResult bindingResult) {
        Map<String, String> errors = new HashMap<>();
        for (FieldError err : bindingResult.getFieldErrors()) {
            errors.put(err.getField(), err.getDefaultMessage());
        }
        return ResponseEntity.badRequest().body(Map.of(
                "status", "error",
                "errors", errors
        ));
    }
}