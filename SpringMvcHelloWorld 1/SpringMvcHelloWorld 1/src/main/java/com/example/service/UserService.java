package com.example.service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Service;

import com.example.model.User;

@Service
public class UserService {

    private List<User> users = new ArrayList<>(); // temporary in-memory storage

    public void registerUser(User user) {
        users.add(user); // save user
    }

    public List<User> getAllUsers() {
        return users;
    }
}