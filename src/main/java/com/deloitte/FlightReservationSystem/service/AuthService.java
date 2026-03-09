package com.deloitte.FlightReservationSystem.service;

import com.deloitte.FlightReservationSystem.config.AppConstants;
import com.deloitte.FlightReservationSystem.dao.UserDao;
import com.deloitte.FlightReservationSystem.exception.BusinessException;
import com.deloitte.FlightReservationSystem.model.SignupRequest;
import com.deloitte.FlightReservationSystem.model.User;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Optional;

/**
 * Service for authentication operations (signup, login)
 */
@Service
public class AuthService {

    private static final Logger logger = LoggerFactory.getLogger(AuthService.class);

    @Autowired
    private UserDao userDao;

    /**
     * Register a new user
     */
    @Transactional
    public User signup(SignupRequest request) {
        logger.info("Attempting to register new user with email: {}", request.getUserEmail());
        
        // Validate password match FIRST (before DB call)
        if (!request.getUserPassword().equals(request.getConfirmPassword())) {
            logger.warn("Signup failed - Passwords do not match for email: {}", request.getUserEmail());
            throw new BusinessException("Passwords do not match");
        }

        // Validate role SECOND (before DB call)
        if (!AppConstants.ROLE_ADMIN.equals(request.getUserRole()) && 
            !AppConstants.ROLE_USER.equals(request.getUserRole())) {
            logger.warn("Signup failed - Invalid role: {} for email: {}", request.getUserRole(), request.getUserEmail());
            throw new BusinessException("Invalid role. Must be ADMIN or USER");
        }

        // Validate email uniqueness LAST (requires DB call)
        Optional<User> existingUser = userDao.findByEmail(request.getUserEmail());
        if (existingUser.isPresent()) {
            logger.warn("Signup failed - Email already registered: {}", request.getUserEmail());
            throw new BusinessException("Email already registered: " + request.getUserEmail());
        }

        // Create user with plain password
        User user = new User();
        user.setUserEmail(request.getUserEmail());
        user.setUserPassword(request.getUserPassword());
        user.setUserRole(request.getUserRole());

        Long userId = userDao.saveUser(user);
        user.setUserId(userId);

        logger.info("User registered successfully with ID: {} and email: {}", userId, user.getUserEmail());
        return user;
    }

    /**
     * Authenticate user login
     */
    public User login(String email, String password) {
        logger.info("Login attempt for email: {}", email);
        
        // Find user by email
        Optional<User> userOpt = userDao.findByEmail(email);
        
        if (!userOpt.isPresent()) {
            logger.warn("Login failed - User not found with email: {}", email);
            throw new BusinessException("Invalid email or password");
        }
        
        User user = userOpt.get();
        
        // Verify password using plain text comparison
        if (!password.equals(user.getUserPassword())) {
            logger.warn("Login failed - Invalid password for email: {}", email);
            throw new BusinessException("Invalid email or password");
        }
        
        logger.info("Login successful for user ID: {} with email: {}", user.getUserId(), email);
        return user;
    }

    /**
     * Get user by ID
     */
    public User getUserById(Long userId) {
        logger.debug("Fetching user by ID: {}", userId);
        return userDao.findById(userId)
                .orElseThrow(() -> {
                    logger.error("User not found with ID: {}", userId);
                    return new BusinessException("User not found with ID: " + userId);
                });
    }
}