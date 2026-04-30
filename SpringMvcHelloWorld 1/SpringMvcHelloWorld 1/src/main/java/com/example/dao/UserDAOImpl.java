package com.example.dao;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.example.dto.UserDTO;

import org.springframework.beans.factory.InitializingBean;

@Repository
public class UserDAOImpl implements UserDAO, InitializingBean {

    @Autowired
    private JdbcTemplate jdbcTemplate;


    @Override
    public void afterPropertiesSet() throws Exception {
        String sql = "CREATE TABLE IF NOT EXISTS \"users\" (" +
                     "\"id\" INT AUTO_INCREMENT PRIMARY KEY, " +
                     "\"fullname\" VARCHAR(255), " +
                     "\"email\" VARCHAR(255) UNIQUE, " +
                     "\"password\" VARCHAR(255), " +
                     "\"phone\" VARCHAR(50), " +
                     "\"position\" VARCHAR(255))";
        jdbcTemplate.execute(sql);
    }

    @Override
    public void register(UserDTO user) {
        String sql = "INSERT INTO \"users\"(\"fullname\", \"email\", \"password\", \"phone\", \"position\") VALUES (?, ?, ?, ?, ?)";

        jdbcTemplate.update(sql,
                user.getFullname(),
                user.getEmail(),
                user.getPassword(),
                user.getPhone(),
                user.getPosition());
    }

    @Override
    public UserDTO login(UserDTO user) {
        try {
            String sql = "SELECT \"id\", \"fullname\", \"email\", \"phone\", \"position\" FROM \"users\" WHERE \"email\"=? AND \"password\"=?";

            return jdbcTemplate.queryForObject(
                    sql,
                    new Object[]{user.getEmail(), user.getPassword()},
                    (rs, rowNum) -> {
                        UserDTO dto = new UserDTO();
                        dto.setId(rs.getInt("id"));
                        dto.setFullname(rs.getString("fullname"));
                        dto.setEmail(rs.getString("email"));
                        dto.setPhone(rs.getString("phone"));
                        dto.setPosition(rs.getString("position"));
                        return dto;
                    }
            );
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }
}