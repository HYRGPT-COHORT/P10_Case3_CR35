package com.deloitte.FlightReservationSystem.controller;

import com.deloitte.FlightReservationSystem.config.AppConstants;
import com.deloitte.FlightReservationSystem.model.Flight;
import com.deloitte.FlightReservationSystem.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.util.List;

/**
 * Controller for user dashboard and flight search
 */
@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired
    private UserService userService;

    /**
     * User dashboard
     */
    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        Long userId = (Long) session.getAttribute(AppConstants.SESSION_USER_ID);
        if (userId == null) {
            return "redirect:/login";
        }

        return "user-dashboard";
    }

    /**
     * Show flight search page
     */
    @GetMapping("/flights/search")
    public String showSearchPage(HttpSession session) {
        Long userId = (Long) session.getAttribute(AppConstants.SESSION_USER_ID);
        if (userId == null) {
            return "redirect:/login";
        }

        return "flight-search";
    }

    /**
     * Search flights
     */
    @GetMapping("/flights/results")
    public String searchFlights(@RequestParam(required = false) String source,
                                @RequestParam(required = false) String destination,
                                HttpSession session,
                                Model model) {
        Long userId = (Long) session.getAttribute(AppConstants.SESSION_USER_ID);
        if (userId == null) {
            return "redirect:/login";
        }

        if (source != null && destination != null && !source.trim().isEmpty() && !destination.trim().isEmpty()) {
            List<Flight> flights = userService.searchFlights(source, destination);
            model.addAttribute("flights", flights);
            model.addAttribute("source", source);
            model.addAttribute("destination", destination);
        }

        return "flight-results";
    }
}