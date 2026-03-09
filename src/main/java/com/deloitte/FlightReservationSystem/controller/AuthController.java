package com.deloitte.FlightReservationSystem.controller;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.deloitte.FlightReservationSystem.config.AppConstants;
import com.deloitte.FlightReservationSystem.model.LoginRequest;
import com.deloitte.FlightReservationSystem.model.SignupRequest;
import com.deloitte.FlightReservationSystem.model.User;
import com.deloitte.FlightReservationSystem.service.AuthService;

/**
 * Controller for authentication operations
 */
@Controller
@RequestMapping("")
public class AuthController {

    @Autowired
    private AuthService authService;

    /**
     * Show home page
     */
    @GetMapping("/")
    public String index(Model model) {
        return "home";
    }

    @GetMapping("/login")
    public String showLoginPage(@RequestParam(required = false) String redirect,
                                @RequestParam(required = false) String flightId,
                                @RequestParam(required = false) String date,
                                Model model,
                                HttpSession session) {
        // Store redirect params in session for after login
        if (redirect != null) {
            session.setAttribute("redirectAfterLogin", redirect);
            session.setAttribute("flightId", flightId);
            session.setAttribute("journeyDate", date);
        }
        model.addAttribute("loginRequest", new LoginRequest());
        return "login";
    }

    /**
     * Process login
     */
    @PostMapping("/login")
    public String login(@Valid @ModelAttribute("loginRequest") LoginRequest loginRequest,
                       BindingResult bindingResult,
                       HttpSession session,
                       Model model,
                       RedirectAttributes redirectAttributes) {
        
        // Check for validation errors
        if (bindingResult.hasErrors()) {
            return "login";
        }
        
        try {
            User user = authService.login(loginRequest.getUserEmail(), loginRequest.getUserPassword());
            
            // Store user info in session
            session.setAttribute(AppConstants.SESSION_USER_ID, user.getUserId());
            session.setAttribute(AppConstants.SESSION_USER_EMAIL, user.getUserEmail());
            session.setAttribute(AppConstants.SESSION_USER_ROLE, user.getUserRole());
            
            // Check if there's a redirect after login (from booking flow)
            String redirect = (String) session.getAttribute("redirectAfterLogin");
            String flightId = (String) session.getAttribute("flightId");
            String journeyDate = (String) session.getAttribute("journeyDate");
            
            // Clear redirect attributes
            session.removeAttribute("redirectAfterLogin");
            session.removeAttribute("flightId");
            session.removeAttribute("journeyDate");
            
            // If user was trying to book, redirect to booking page
            if ("book".equals(redirect) && flightId != null) {
                String url = "/bookings/book/" + flightId;
                if (journeyDate != null) {
                    url += "?date=" + journeyDate;
                }
                return "redirect:" + url;
            }
            
            // Default redirect based on role
            if (AppConstants.ROLE_ADMIN.equals(user.getUserRole())) {
                return "redirect:/admin/dashboard";
            } else {
                return "redirect:/user/dashboard";
            }
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/login";
        }
    }

    /**
     * Show signup page
     */
    @GetMapping("/signup")
    public String showSignupPage(Model model) {
        model.addAttribute("signupRequest", new SignupRequest());
        return "signup";
    }

    /**
     * Process signup
     */
    @PostMapping("/signup")
    public String signup(@Valid @ModelAttribute("signupRequest") SignupRequest signupRequest,
                        BindingResult bindingResult,
                        Model model,
                        RedirectAttributes redirectAttributes) {
        
        // Check for validation errors
        if (bindingResult.hasErrors()) {
            return "signup";
        }
        
        try {
            authService.signup(signupRequest);
            redirectAttributes.addFlashAttribute("success", "Registration successful! Please login.");
            return "redirect:/login";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/signup";
        }
    }

    /**
     * Logout
     */
    @GetMapping("/logout")
    public String logout(HttpSession session, RedirectAttributes redirectAttributes) {
        session.invalidate();
        redirectAttributes.addFlashAttribute("success", "Logged out successfully!");
        return "redirect:/";
    }
}