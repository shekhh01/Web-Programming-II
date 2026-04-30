package com.example.service;

import java.io.File;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import com.example.dao.BookingDAO;
import com.example.dto.BookingDTO;

@Service
public class BookingService {

    @Autowired
    private BookingDAO bookingDAO;

    public void saveBooking(BookingDTO booking, MultipartFile image, String uploadDir) {
        try {
            if (image != null && !image.isEmpty()) {
                String fileName = UUID.randomUUID() + "_" + image.getOriginalFilename();

                File dir = new File(uploadDir);
                if (!dir.exists()) {
                    dir.mkdirs();
                }

                image.transferTo(new File(dir, fileName));
                booking.setImagePath(fileName);
            }

            bookingDAO.saveBooking(booking);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}