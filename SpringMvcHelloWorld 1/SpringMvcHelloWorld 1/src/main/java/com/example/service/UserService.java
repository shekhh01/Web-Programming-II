package com.example.service;

import java.util.ArrayList;
import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import com.example.dao.UserDAO;
import com.example.dto.UserDTO;
import com.example.model.User;

/**
 * Service layer for User.
 *
 * Responsibilities:
 * 1. Business logic
 * 2. Convert User ↔ UserDTO
 * 3. Interact with DAO
 */
@Service
public class UserService {

    private static final Logger logger = LoggerFactory.getLogger(UserService.class);

    private final UserDAO userDAO;

    /**
     * Constructor Injection
     */
    public UserService(UserDAO userDAO) {
        this.userDAO = userDAO;
    }

    /**
     * REGISTER user
     */
    public User registerUser(String fullName, String email, String username, String password) {

        logger.info("Registering new user: fullName={}, email={}, username={}", fullName, email, username);

        // Convert to DTO
        UserDTO dto = new UserDTO(fullName, username, email, password);

        // Save to DB
        UserDTO saved = userDAO.save(dto);

        logger.info("User registered successfully with id: {}", saved.getId());

        return toUser(saved);
    }

    /**
     * GET all users
     */
    public List<User> getAllUsers() {

        List<UserDTO> dtos = userDAO.findAll();
        logger.info("Retrieved {} users from database", dtos.size());

        List<User> users = new ArrayList<>();
        for (UserDTO dto : dtos) {
            users.add(toUser(dto));
        }

        return users;
    }

    /**
     * GET user by ID
     */
    public User getUserById(Long id) {

        UserDTO dto = userDAO.findById(id);

        if (dto == null) {
            logger.info("User not found with id: {}", id);
            return null;
        }

        return toUser(dto);
    }

    /**
     * UPDATE user
     */
    public User updateUser(Long id, User updated) {

        UserDTO dto = new UserDTO(
                updated.getId(),
                updated.getFullName(),
                updated.getUsername(),
                updated.getEmail(),
                updated.getPassword()
        );

        UserDTO result = userDAO.update(id, dto);

        if (result == null) {
            logger.info("Cannot update - user not found with id: {}", id);
            return null;
        }

        return toUser(result);
    }

    /**
     * DELETE user
     */
    public boolean deleteUser(Long id) {

        boolean deleted = userDAO.delete(id);

        if (!deleted) {
            logger.info("Cannot delete - user not found with id: {}", id);
        }

        return deleted;
    }

    /**
     * Convert DTO → Model
     */
    private User toUser(UserDTO dto) {

        User user = new User(
                dto.getFullName(),
                dto.getUsername(),
                dto.getEmail(),
                dto.getPassword()
        );

        user.setId(dto.getId());

        return user;
    }
}