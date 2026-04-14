package com.example.dao;

import java.sql.PreparedStatement;
import java.sql.Statement;
import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import com.example.dto.UserDTO;

@Repository
public class UserDAOImpl implements UserDAO {

    private static final Logger logger = LoggerFactory.getLogger(UserDAOImpl.class);

    private final JdbcTemplate jdbcTemplate;

    // Convert database row into UserDTO object
    private final RowMapper<UserDTO> rowMapper = (rs, rowNum) -> new UserDTO(
            rs.getLong("id"),
            rs.getString("username"),
            rs.getString("password"),
            rs.getString("email")
    );

    public UserDAOImpl(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
        initTable();
    }

    // Create fresh table (removes old FULL_NAME error)
    private void initTable() {
        try {
            // Delete old table if exists
            jdbcTemplate.execute("DROP TABLE IF EXISTS users");

            // Create new clean table
            jdbcTemplate.execute(
                    "CREATE TABLE users (" +
                            "id BIGINT AUTO_INCREMENT PRIMARY KEY, " +
                            "username VARCHAR(255) NOT NULL UNIQUE, " +
                            "password VARCHAR(255) NOT NULL, " +
                            "email VARCHAR(255) NOT NULL" +
                            ")"
            );

            logger.info("Users table created successfully.");

        } catch (Exception e) {
            logger.error("Error creating users table: {}", e.getMessage(), e);
            throw e;
        }
    }

    // Save new user
    @Override
    public UserDTO save(UserDTO user) {

        String sql = "INSERT INTO users (username, password, email) VALUES (?, ?, ?)";

        try {
            KeyHolder keyHolder = new GeneratedKeyHolder();

            jdbcTemplate.update(connection -> {
                PreparedStatement ps =
                        connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);

                ps.setString(1, user.getUsername());
                ps.setString(2, user.getPassword());
                ps.setString(3, user.getEmail());

                return ps;
            }, keyHolder);

            Long id = keyHolder.getKey().longValue();
            user.setId(id);

            logger.info("User saved successfully with ID {}", id);

            return user;

        } catch (Exception e) {
            logger.error("Error saving user: {}", e.getMessage(), e);
            throw e;
        }
    }

    // Find user by username
    @Override
    public UserDTO findByUsername(String username) {

        try {
            List<UserDTO> users = jdbcTemplate.query(
                    "SELECT * FROM users WHERE username = ?",
                    rowMapper,
                    username
            );

            if (users.isEmpty()) {
                return null;
            }

            return users.get(0);

        } catch (Exception e) {
            logger.error("Error finding user: {}", e.getMessage(), e);
            throw e;
        }
    }
}