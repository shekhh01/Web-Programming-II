package com.example.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.validation.BindingResult;
import org.springframework.validation.FieldError;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.example.model.Employee;
import com.example.service.EmployeeService;

import jakarta.validation.Valid;

@Controller
public class EmployeeController {

    private static final Logger logger = LoggerFactory.getLogger(EmployeeController.class);

    @Autowired
    private EmployeeService employeeService;

    // =========================
    // SIGNUP PAGE (VIEW)
    // =========================
    @GetMapping("/signup")
    public String showSignupPage() {
        return "employeeForm";
    }

    // =========================
    // SIGNUP SUBMIT (FORM)
    // =========================
    @PostMapping("/signup")
    public String signupEmployee(
            @RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("contactNumber") String contactNumber,
            @RequestParam("position") String position,
            org.springframework.ui.Model model) {

        try {
            Employee employee = employeeService.registerEmployee(name, email, contactNumber, position);

            model.addAttribute("employee", employee);
            return "employeeSummary";

        } catch (Exception e) {
            logger.error("Signup failed: {}", e.getMessage(), e);
            model.addAttribute("errorMessage", "Signup failed. Please try again.");
            return "employeeForm";
        }
    }

    // =========================
    // REST: CREATE EMPLOYEE
    // =========================
    @PostMapping("/api/employees")
    @ResponseBody
    public ResponseEntity<?> createEmployee(
            @Valid @RequestBody Employee employee,
            BindingResult bindingResult) {

        if (bindingResult.hasErrors()) {
            return buildErrorResponse(bindingResult);
        }

        try {
            Employee saved = employeeService.registerEmployee(
                    employee.getName(),
                    employee.getEmail(),
                    employee.getContactNumber(),
                    employee.getPosition()
            );

            Map<String, Object> response = new HashMap<>();
            response.put("status", "success");
            response.put("employee", saved);
            return ResponseEntity.ok(response);

        } catch (Exception e) {
            Map<String, Object> response = new HashMap<>();
            response.put("status", "error");
            response.put("message", "Database error");
            return ResponseEntity.status(500).body(response);
        }
    }

    // =========================
    // GET ALL
    // =========================
    @GetMapping("/api/employees")
    @ResponseBody
    public ResponseEntity<?> getAll() {
        List<Employee> list = employeeService.getAllEmployees();

        Map<String, Object> response = new HashMap<>();
        response.put("status", "success");
        response.put("employees", list);

        return ResponseEntity.ok(response);
    }

    // =========================
    // GET BY ID
    // =========================
    @GetMapping("/api/employees/{id}")
    @ResponseBody
    public ResponseEntity<?> getById(@PathVariable Long id) {

        Employee emp = employeeService.getEmployeeById(id);

        if (emp == null) {
            Map<String, Object> res = new HashMap<>();
            res.put("status", "error");
            res.put("message", "Not found");
            return ResponseEntity.status(404).body(res);
        }

        Map<String, Object> response = new HashMap<>();
        response.put("status", "success");
        response.put("employee", emp);

        return ResponseEntity.ok(response);
    }

    // =========================
    // UPDATE
    // =========================
    @PutMapping("/api/employees/{id}")
    @ResponseBody
    public ResponseEntity<?> update(
            @PathVariable Long id,
            @Valid @RequestBody Employee employee,
            BindingResult bindingResult) {

        if (bindingResult.hasErrors()) {
            return buildErrorResponse(bindingResult);
        }

        Employee updated = employeeService.updateEmployee(id, employee);

        if (updated == null) {
            Map<String, Object> res = new HashMap<>();
            res.put("status", "error");
            res.put("message", "Not found");
            return ResponseEntity.status(404).body(res);
        }

        Map<String, Object> res = new HashMap<>();
        res.put("status", "success");
        res.put("employee", updated);

        return ResponseEntity.ok(res);
    }

    // =========================
    // DELETE
    // =========================
    @DeleteMapping("/api/employees/{id}")
    @ResponseBody
    public ResponseEntity<?> delete(@PathVariable Long id) {

        boolean deleted = employeeService.deleteEmployee(id);

        if (!deleted) {
            Map<String, Object> res = new HashMap<>();
            res.put("status", "error");
            res.put("message", "Not found");
            return ResponseEntity.status(404).body(res);
        }

        Map<String, Object> res = new HashMap<>();
        res.put("status", "success");
        res.put("message", "Deleted");

        return ResponseEntity.ok(res);
    }

    // =========================
    // ERROR HANDLER
    // =========================
    private ResponseEntity<?> buildErrorResponse(BindingResult bindingResult) {

        Map<String, String> errors = new HashMap<>();

        for (FieldError error : bindingResult.getFieldErrors()) {
            errors.put(error.getField(), error.getDefaultMessage());
        }

        Map<String, Object> response = new HashMap<>();
        response.put("status", "error");
        response.put("errors", errors);

        return ResponseEntity.badRequest().body(response);
    }
}