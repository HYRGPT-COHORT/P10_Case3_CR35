package com.deloitte.FlightReservationSystem.service;

import com.deloitte.FlightReservationSystem.dao.UserDao;
import com.deloitte.FlightReservationSystem.exception.BusinessException;
import com.deloitte.FlightReservationSystem.model.SignupRequest;
import com.deloitte.FlightReservationSystem.model.User;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.DisplayName;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.MockitoAnnotations;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.*;

/**
 * Unit tests for AuthService
 * Tests login and signup functionality
 */
@DisplayName("AuthService Tests")
class AuthServiceTest {

    @Mock
    private UserDao userDao;

    @InjectMocks
    private AuthService authService;

    private User testUser;
    private SignupRequest signupRequest;
    private String plainPassword = "password123";

    @BeforeEach
    void setUp() {
        MockitoAnnotations.openMocks(this);
        
        // Create test user with plain password
        testUser = new User();
        testUser.setUserId(1L);
        testUser.setUserEmail("test@example.com");
        testUser.setUserPassword(plainPassword);
        testUser.setUserRole("USER");
        
        // Create signup request with plain password
        signupRequest = new SignupRequest();
        signupRequest.setUserEmail("test@example.com");
        signupRequest.setUserPassword(plainPassword);
        signupRequest.setConfirmPassword(plainPassword);
        signupRequest.setUserRole("USER");
    }

    // ============= LOGIN TESTS =============

    @Test
    @DisplayName("Login - Successful login with valid credentials")
    void testLogin_Success() {
        // Arrange: Mock findByEmail to return user with plain password
        when(userDao.findByEmail(testUser.getUserEmail()))
            .thenReturn(Optional.of(testUser));

        // Act: Login with plain password
        User result = authService.login(testUser.getUserEmail(), plainPassword);

        // Assert
        assertNotNull(result);
        assertEquals(testUser.getUserEmail(), result.getUserEmail());
        assertEquals(testUser.getUserId(), result.getUserId());
        verify(userDao, times(1)).findByEmail(testUser.getUserEmail());
    }

    @Test
    @DisplayName("Login - Fail when user not found")
    void testLogin_UserNotFound() {
        // Arrange: Mock findByEmail to return empty
        when(userDao.findByEmail(anyString())).thenReturn(Optional.empty());

        // Act & Assert
        BusinessException exception = assertThrows(BusinessException.class, () -> {
            authService.login("nonexistent@example.com", "password123");
        });

        assertEquals("Invalid email or password", exception.getMessage());
        verify(userDao, times(1)).findByEmail("nonexistent@example.com");
    }

    @Test
    @DisplayName("Login - Fail when password is incorrect")
    void testLogin_WrongPassword() {
        // Arrange: Mock findByEmail to return user with hashed password
        when(userDao.findByEmail(testUser.getUserEmail()))
            .thenReturn(Optional.of(testUser));

        // Act & Assert: Try login with wrong password
        BusinessException exception = assertThrows(BusinessException.class, () -> {
            authService.login(testUser.getUserEmail(), "wrongpassword");
        });

        assertEquals("Invalid email or password", exception.getMessage());
        verify(userDao, times(1)).findByEmail(testUser.getUserEmail());
    }

    // ============= SIGNUP TESTS =============

    @Test
    @DisplayName("Signup - Successful registration with valid data")
    void testSignup_Success() {
        // Arrange
        when(userDao.findByEmail(signupRequest.getUserEmail())).thenReturn(Optional.empty());
        when(userDao.saveUser(any(User.class))).thenReturn(1L);

        // Act
        User result = authService.signup(signupRequest);

        // Assert
        assertNotNull(result);
        assertEquals(signupRequest.getUserEmail(), result.getUserEmail());
        assertEquals(signupRequest.getUserPassword(), result.getUserPassword());
        assertEquals(signupRequest.getUserRole(), result.getUserRole());
        assertEquals(1L, result.getUserId());
        verify(userDao, times(1)).findByEmail(signupRequest.getUserEmail());
        verify(userDao, times(1)).saveUser(any(User.class));
    }

    @Test
    @DisplayName("Signup - Fail when email already exists")
    void testSignup_EmailAlreadyExists() {
        // Arrange
        when(userDao.findByEmail(signupRequest.getUserEmail())).thenReturn(Optional.of(testUser));

        // Act & Assert
        BusinessException exception = assertThrows(BusinessException.class, () -> {
            authService.signup(signupRequest);
        });

        assertTrue(exception.getMessage().contains("Email already registered"));
        verify(userDao, times(1)).findByEmail(signupRequest.getUserEmail());
        verify(userDao, never()).saveUser(any(User.class));
    }

    @Test
    @DisplayName("Signup - Fail when passwords do not match")
    void testSignup_PasswordMismatch() {
        // Arrange
        signupRequest.setConfirmPassword("differentPassword");

        // Act & Assert
        BusinessException exception = assertThrows(BusinessException.class, () -> {
            authService.signup(signupRequest);
        });

        assertEquals("Passwords do not match", exception.getMessage());
        verify(userDao, never()).findByEmail(anyString());
        verify(userDao, never()).saveUser(any(User.class));
    }

    @Test
    @DisplayName("Signup - Fail when role is invalid")
    void testSignup_InvalidRole() {
        // Arrange
        signupRequest.setUserRole("INVALID_ROLE");

        // Act & Assert
        BusinessException exception = assertThrows(BusinessException.class, () -> {
            authService.signup(signupRequest);
        });

        assertEquals("Invalid role. Must be ADMIN or USER", exception.getMessage());
        verify(userDao, never()).findByEmail(anyString());
        verify(userDao, never()).saveUser(any(User.class));
    }

    @Test
    @DisplayName("Signup - Success with ADMIN role")
    void testSignup_AdminRole() {
        // Arrange
        signupRequest.setUserRole("ADMIN");
        when(userDao.findByEmail(signupRequest.getUserEmail())).thenReturn(Optional.empty());
        when(userDao.saveUser(any(User.class))).thenReturn(2L);

        // Act
        User result = authService.signup(signupRequest);

        // Assert
        assertNotNull(result);
        assertEquals("ADMIN", result.getUserRole());
        verify(userDao, times(1)).saveUser(argThat(user -> "ADMIN".equals(user.getUserRole())));
    }

    @Test
    @DisplayName("Signup - Success with USER role")
    void testSignup_UserRole() {
        // Arrange
        signupRequest.setUserRole("USER");
        when(userDao.findByEmail(signupRequest.getUserEmail())).thenReturn(Optional.empty());
        when(userDao.saveUser(any(User.class))).thenReturn(3L);

        // Act
        User result = authService.signup(signupRequest);

        // Assert
        assertNotNull(result);
        assertEquals("USER", result.getUserRole());
        verify(userDao, times(1)).saveUser(argThat(user -> "USER".equals(user.getUserRole())));
    }

    @Test
    @DisplayName("Signup - Verify password is stored correctly")
    void testSignup_PasswordStorage() {
        // Arrange
        String password = "securePassword123";
        signupRequest.setUserPassword(password);
        signupRequest.setConfirmPassword(password);
        when(userDao.findByEmail(signupRequest.getUserEmail())).thenReturn(Optional.empty());
        when(userDao.saveUser(any(User.class))).thenReturn(4L);

        // Act
        User result = authService.signup(signupRequest);

        // Assert
        assertNotNull(result);
        assertEquals(password, result.getUserPassword());
        verify(userDao, times(1)).saveUser(argThat(user -> password.equals(user.getUserPassword())));
    }

    @Test
    @DisplayName("Signup - Verify userId is set after save")
    void testSignup_UserIdSet() {
        // Arrange
        Long expectedUserId = 100L;
        when(userDao.findByEmail(signupRequest.getUserEmail())).thenReturn(Optional.empty());
        when(userDao.saveUser(any(User.class))).thenReturn(expectedUserId);

        // Act
        User result = authService.signup(signupRequest);

        // Assert
        assertNotNull(result);
        assertEquals(expectedUserId, result.getUserId());
    }

    // ============= GET USER BY ID TESTS =============

    @Test
    @DisplayName("Get User By ID - Success")
    void testGetUserById_Success() {
        // Arrange
        Long userId = 1L;
        when(userDao.findById(userId)).thenReturn(Optional.of(testUser));

        // Act
        User result = authService.getUserById(userId);

        // Assert
        assertNotNull(result);
        assertEquals(testUser.getUserId(), result.getUserId());
        assertEquals(testUser.getUserEmail(), result.getUserEmail());
        verify(userDao, times(1)).findById(userId);
    }

    @Test
    @DisplayName("Get User By ID - Fail when user not found")
    void testGetUserById_NotFound() {
        // Arrange
        Long userId = 999L;
        when(userDao.findById(userId)).thenReturn(Optional.empty());

        // Act & Assert
        BusinessException exception = assertThrows(BusinessException.class, () -> {
            authService.getUserById(userId);
        });

        assertTrue(exception.getMessage().contains("User not found"));
        verify(userDao, times(1)).findById(userId);
    }
}