package com.example.dao;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.example.dto.BookingDTO;

import org.springframework.beans.factory.InitializingBean;

@Repository
public class BookingDAOImpl implements BookingDAO, InitializingBean {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Override
    public void afterPropertiesSet() throws Exception {
        String sql = "CREATE TABLE IF NOT EXISTS \"bookings\" (" +
                     "\"id\" INT AUTO_INCREMENT PRIMARY KEY, " +
                     "\"user_id\" INT, " +
                     "\"name\" VARCHAR(255), " +
                     "\"email\" VARCHAR(255), " +
                     "\"phone\" VARCHAR(50), " +
                     "\"details\" TEXT, " +
                     "\"image_path\" VARCHAR(255))";
        jdbcTemplate.execute(sql);
    }

    @Override
    public void saveBooking(BookingDTO booking) {

        String sql = "INSERT INTO \"bookings\"(\"user_id\", \"name\", \"email\", \"phone\", \"details\", \"image_path\") VALUES (?, ?, ?, ?, ?, ?)";

        jdbcTemplate.update(
                sql,
                booking.getUserId(),
                booking.getName(),
                booking.getEmail(),
                booking.getPhone(),
                booking.getDetails(),
                booking.getImagePath()
        );
    }
}