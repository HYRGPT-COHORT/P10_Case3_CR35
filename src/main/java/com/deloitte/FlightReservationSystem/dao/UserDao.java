package com.deloitte.FlightReservationSystem.dao;

import com.deloitte.FlightReservationSystem.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.core.namedparam.MapSqlParameterSource;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Optional;

@Repository
public class UserDao {

    @Autowired
    private NamedParameterJdbcTemplate jdbcTemplate;

    private static final RowMapper<User> USER_ROW_MAPPER = new RowMapper<User>() {
        @Override
        public User mapRow(ResultSet rs, int rowNum) throws SQLException {
            User user = new User();
            user.setUserId(rs.getLong("user_id"));
            user.setUserEmail(rs.getString("user_email"));
            user.setUserPassword(rs.getString("user_password"));
            user.setUserRole(rs.getString("user_role"));
            return user;
        }
    };

    /**
     * Save a new user
     */
    public Long saveUser(User user) {
        String sql = "INSERT INTO users (user_email, user_password, user_role) " +
                     "VALUES (:email, :password, :role)";
        
        MapSqlParameterSource params = new MapSqlParameterSource();
        params.addValue("email", user.getUserEmail());
        params.addValue("password", user.getUserPassword());
        params.addValue("role", user.getUserRole());

        KeyHolder keyHolder = new GeneratedKeyHolder();
        jdbcTemplate.update(sql, params, keyHolder);
        return keyHolder.getKey().longValue();
    }

    /**
     * Find user by email
     */
    public Optional<User> findByEmail(String email) {
        String sql = "SELECT * FROM users WHERE user_email = :email";
        
        MapSqlParameterSource params = new MapSqlParameterSource();
        params.addValue("email", email);

        try {
            User user = jdbcTemplate.queryForObject(sql, params, USER_ROW_MAPPER);
            return Optional.ofNullable(user);
        } catch (Exception e) {
            return Optional.empty();
        }
    }

    /**
     * Validate user login credentials
     */
    public Optional<User> validateLogin(String email, String password) {
        String sql = "SELECT * FROM users WHERE user_email = :email AND user_password = :password";
        
        MapSqlParameterSource params = new MapSqlParameterSource();
        params.addValue("email", email);
        params.addValue("password", password);

        try {
            User user = jdbcTemplate.queryForObject(sql, params, USER_ROW_MAPPER);
            return Optional.ofNullable(user);
        } catch (Exception e) {
            return Optional.empty();
        }
    }

    /**
     * Find user by ID
     */
    public Optional<User> findById(Long userId) {
        String sql = "SELECT * FROM users WHERE user_id = :userId";
        
        MapSqlParameterSource params = new MapSqlParameterSource();
        params.addValue("userId", userId);

        try {
            User user = jdbcTemplate.queryForObject(sql, params, USER_ROW_MAPPER);
            return Optional.ofNullable(user);
        } catch (Exception e) {
            return Optional.empty();
        }
    }

    /**
     * Update user information
     */
    public void updateUser(User user) {
        String sql = "UPDATE users SET user_password = :password WHERE user_id = :userId";
        
        MapSqlParameterSource params = new MapSqlParameterSource();
        params.addValue("password", user.getUserPassword());
        params.addValue("userId", user.getUserId());

        jdbcTemplate.update(sql, params);
    }
}