package com.example.dao;

import com.example.dto.BookingDTO;

public interface BookingDAO {

    // Save new booking
    void saveBooking(BookingDTO booking);
}