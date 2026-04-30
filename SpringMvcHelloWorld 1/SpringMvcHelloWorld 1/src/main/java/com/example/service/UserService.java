package com.example.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.dao.UserDAO;
import com.example.dto.UserDTO;

@Service
public class UserService {

    @Autowired
    private UserDAO userDAO;

    // Register a new user into the system
    public void register(UserDTO user) {
        userDAO.register(user);
    }

    // Validate login credentials and return user if valid, otherwise return null
    public UserDTO login(UserDTO user) {
        return userDAO.login(user);
    }
}