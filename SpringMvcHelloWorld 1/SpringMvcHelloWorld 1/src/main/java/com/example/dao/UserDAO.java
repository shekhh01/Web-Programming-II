package com.example.dao;

import com.example.dto.UserDTO;

public interface UserDAO {

    // Register new user
    void register(UserDTO user);

    // Login existing user
    UserDTO login(UserDTO user);
}