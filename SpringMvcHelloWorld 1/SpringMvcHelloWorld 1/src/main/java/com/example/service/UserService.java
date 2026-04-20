package com.example.service;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HexFormat;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import com.example.dao.UserDAO;
import com.example.dto.UserDTO;

@Service
public class UserService {

    private static final Logger logger =
            LoggerFactory.getLogger(UserService.class);

    private final UserDAO userDAO;

    public UserService(UserDAO userDAO) {
        this.userDAO = userDAO;
    }

    /**
     * Safe registration for concurrent users
     */
    public synchronized boolean registerUser(
            String username,
            String password,
            String email) {

        try {
            if (userDAO.findByUsername(username) != null) {
                logger.warn("Username '{}' already exists", username);
                return false;
            }

            String hashedPassword = hashPassword(password);

            UserDTO user =
                    new UserDTO(username, hashedPassword, email);

            userDAO.save(user);

            logger.info("User '{}' registered", username);
            return true;

        } catch (Exception e) {

            logger.error("Registration failed for {} : {}",
                    username,
                    e.getMessage());

            return false;
        }
    }

    /**
     * Login authentication
     */
    public boolean authenticate(String username, String password) {

        try {
            UserDTO user = userDAO.findByUsername(username);

            if (user == null) {
                return false;
            }

            String hashedPassword = hashPassword(password);

            return hashedPassword.equals(user.getPassword());

        } catch (Exception e) {

            logger.error("Login error: {}", e.getMessage());
            return false;
        }
    }

    /**
     * SHA-256 password hashing
     */
    private String hashPassword(String password) {

        try {
            MessageDigest digest =
                    MessageDigest.getInstance("SHA-256");

            byte[] hash =
                    digest.digest(password.getBytes(StandardCharsets.UTF_8));

            return HexFormat.of().formatHex(hash);

        } catch (NoSuchAlgorithmException e) {

            throw new RuntimeException(e);
        }
    }
}