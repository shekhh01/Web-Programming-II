package com.example.model;

public class Booking {

    private int id;
    private int userId;
    private String serviceType;
    private String bookingDate;
    private String budget;
    private String description;
    private String imagePath;

    // Default Constructor
    public Booking() {
    }

    // Parameterized Constructor
    public Booking(int id, int userId, String serviceType, String bookingDate,
                   String budget, String description, String imagePath) {
        this.id = id;
        this.userId = userId;
        this.serviceType = serviceType;
        this.bookingDate = bookingDate;
        this.budget = budget;
        this.description = description;
        this.imagePath = imagePath;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getServiceType() {
        return serviceType;
    }

    public void setServiceType(String serviceType) {
        this.serviceType = serviceType;
    }

    public String getBookingDate() {
        return bookingDate;
    }

    public void setBookingDate(String bookingDate) {
        this.bookingDate = bookingDate;
    }

    public String getBudget() {
        return budget;
    }

    public void setBudget(String budget) {
        this.budget = budget;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }

    // toString Method
    @Override
    public String toString() {
        return "Booking{" +
                "id=" + id +
                ", userId=" + userId +
                ", serviceType='" + serviceType + '\'' +
                ", bookingDate='" + bookingDate + '\'' +
                ", budget='" + budget + '\'' +
                ", description='" + description + '\'' +
                ", imagePath='" + imagePath + '\'' +
                '}';
    }
}