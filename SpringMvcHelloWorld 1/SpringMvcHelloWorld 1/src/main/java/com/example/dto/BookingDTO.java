package com.example.dto;

import java.io.Serializable;

public class BookingDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private int id;
    private int userId;
    private String name;
    private String email;
    private String phone;
    private String details;
    private String imagePath;

    public BookingDTO() {
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getDetails() { return details; }
    public void setDetails(String details) { this.details = details; }

    public String getImagePath() { return imagePath; }
    public void setImagePath(String imagePath) { this.imagePath = imagePath; }
}