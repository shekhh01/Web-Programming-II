package com.example.dao;

import java.util.List;

import com.example.dto.UserDTO;

/**
 * DAO Interface for User database operations.
 *
 * Defines CRUD operations for Users:
 * - Save (Register)
 * - Read (All / By ID)
 * - Update
 * - Delete
 */
public interface UserDAO {

    /**
     * INSERT a new user into the database
     * Used during registration
     */
    UserDTO save(UserDTO user);

    /**
     * SELECT all users
     */
    List<UserDTO> findAll();

    /**
     * SELECT user by ID
     */
    UserDTO findById(Long id);

    /**
     * UPDATE user details by ID
     */
    UserDTO update(Long id, UserDTO user);

    /**
     * DELETE user by ID
     */
    boolean delete(Long id);
}