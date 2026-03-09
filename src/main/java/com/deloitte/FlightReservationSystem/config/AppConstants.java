package com.deloitte.FlightReservationSystem.config;

/**
 * Application-wide constants
 */
public class AppConstants {
    
    // User Roles
    public static final String ROLE_ADMIN = "ADMIN";
    public static final String ROLE_USER = "USER";
    
    // Booking Status
    public static final String STATUS_BOOKED = "booked";
    public static final String STATUS_CANCELLED = "cancelled";
    
    // Ticket Status
    public static final String TICKET_BOOKED = "booked";
    public static final String TICKET_CANCELLED = "cancelled";
    
    // Gender Options
    public static final String GENDER_MALE = "MALE";
    public static final String GENDER_FEMALE = "FEMALE";
    public static final String GENDER_OTHER = "OTHER";
    
    // Session Attributes
    public static final String SESSION_USER_ID = "userId";
    public static final String SESSION_USER_EMAIL = "userEmail";
    public static final String SESSION_USER_ROLE = "userRole";
    
    // Default Flight Capacity
    public static final int DEFAULT_CAPACITY = 20;
}