package com.deloitte.FlightReservationSystem.exception;


import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpServletRequest;

/**
 * Global exception handler for the application
 * Catches exceptions and displays friendly error pages
 */
@ControllerAdvice
public class GlobalExceptionHandler {

    private static final Logger logger = LoggerFactory.getLogger(GlobalExceptionHandler.class);

    @ExceptionHandler(ResourceNotFoundException.class)
    public ModelAndView handleResourceNotFound(HttpServletRequest request, ResourceNotFoundException ex) {
        logger.warn("Resource not found: {} - URI: {}", ex.getMessage(), request.getRequestURI());
        ModelAndView mav = new ModelAndView("error");
        mav.addObject("errorTitle", "Resource Not Found");
        mav.addObject("errorMessage", ex.getMessage());
        mav.addObject("status", 404);
        return mav;
    }

    @ExceptionHandler(BusinessException.class)
    public ModelAndView handleBusinessException(HttpServletRequest request, BusinessException ex) {
        logger.warn("Business exception: {} - URI: {}", ex.getMessage(), request.getRequestURI());
        ModelAndView mav = new ModelAndView("error");
        mav.addObject("errorTitle", "Business Error");
        mav.addObject("errorMessage", ex.getMessage());
        mav.addObject("status", 400);
        return mav;
    }

    @ExceptionHandler(Exception.class)
    public ModelAndView handleGenericException(HttpServletRequest request, Exception ex) {
        logger.error("Unexpected error occurred - URI: {}", request.getRequestURI(), ex);
        ModelAndView mav = new ModelAndView("error");
        mav.addObject("errorTitle", "Internal Server Error");
        mav.addObject("errorMessage", "An unexpected error occurred: " + ex.getMessage());
        mav.addObject("status", 500);
        return mav;
    }
}