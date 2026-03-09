package com.deloitte.FlightReservationSystem.controller;


import com.deloitte.FlightReservationSystem.config.AppConstants;
import com.deloitte.FlightReservationSystem.model.Flight;
import com.deloitte.FlightReservationSystem.model.FlightRequest;
import com.deloitte.FlightReservationSystem.service.AdminService;
import com.deloitte.FlightReservationSystem.service.BookingService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;
import java.util.List;

/**
 * Controller for admin operations
 */
@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private AdminService adminService;

    @Autowired
    private BookingService bookingService;

    /**
     * Admin dashboard
     */
    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        // Check if user is admin
        String role = (String) session.getAttribute(AppConstants.SESSION_USER_ROLE);
        if (!AppConstants.ROLE_ADMIN.equals(role)) {
            return "redirect:/login";
        }

        return "admin-dashboard";
    }

    /**
     * Show add flight form
     */
    @GetMapping("/flights/new")
    public String showAddFlightForm(HttpSession session, Model model) {
        // Check if user is admin
        String role = (String) session.getAttribute(AppConstants.SESSION_USER_ROLE);
        if (!AppConstants.ROLE_ADMIN.equals(role)) {
            return "redirect:/login";
        }

        model.addAttribute("flightRequest", new FlightRequest());
        return "admin-add-flight";
    }

    /**
     * Add a new flight
     */
    @PostMapping("/flights")
    public String addFlight(@Valid @ModelAttribute("flightRequest") FlightRequest flightRequest,
                           BindingResult bindingResult,
                           HttpSession session,
                           Model model,
                           RedirectAttributes redirectAttributes) {
        // Check if user is admin
        String role = (String) session.getAttribute(AppConstants.SESSION_USER_ROLE);
        if (!AppConstants.ROLE_ADMIN.equals(role)) {
            return "redirect:/login";
        }

        // Check for validation errors
        if (bindingResult.hasErrors()) {
            return "admin-add-flight";
        }

        try {
            // Convert FlightRequest to Flight
            Flight flight = new Flight();
            flight.setFlightNumber(flightRequest.getFlightNumber());
            flight.setSource(flightRequest.getSource());
            flight.setDestination(flightRequest.getDestination());
            flight.setDepartureTime(flightRequest.getDepartureTime());
            flight.setArrivalTime(flightRequest.getArrivalTime());
            flight.setCapacity(flightRequest.getCapacity());
            flight.setPricePerSeat(flightRequest.getPricePerSeat());
            
            adminService.addFlight(flight);
            redirectAttributes.addFlashAttribute("success", "Flight added successfully!");
            return "redirect:/admin/flights";
        } catch (Exception e) {
            model.addAttribute("error", e.getMessage());
            return "admin-add-flight";
        }
    }

    /**
     * View all flights
     */
    @GetMapping("/flights")
    public String viewFlights(HttpSession session, Model model) {
        // Check if user is admin
        String role = (String) session.getAttribute(AppConstants.SESSION_USER_ROLE);
        if (!AppConstants.ROLE_ADMIN.equals(role)) {
            return "redirect:/login";
        }

        List<Flight> flights = adminService.getAllFlights();
        model.addAttribute("flights", flights);
        return "admin-flights";
    }

    /**
     * View all bookings
     */
    @GetMapping("/bookings")
    public String viewAllBookings(HttpSession session, Model model) {
        // Check if user is admin
        String role = (String) session.getAttribute(AppConstants.SESSION_USER_ROLE);
        if (!AppConstants.ROLE_ADMIN.equals(role)) {
            return "redirect:/login";
        }

        model.addAttribute("bookings", bookingService.getAllBookings());
        return "admin-bookings";
    }
    
    /**
     * View flight analytics - upcoming and completed journeys
     */
    @GetMapping("/analytics")
    public String viewFlightAnalytics(HttpSession session, Model model) {
        // Check if user is admin
        String role = (String) session.getAttribute(AppConstants.SESSION_USER_ROLE);
        if (!AppConstants.ROLE_ADMIN.equals(role)) {
            return "redirect:/login";
        }

        model.addAttribute("analytics", adminService.getFlightAnalytics());
        return "admin-analytics";
    }
    
}