package com.deloitte.FlightReservationSystem.controller;
import com.deloitte.FlightReservationSystem.model.Flight;
import com.deloitte.FlightReservationSystem.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

/**
 * Public controller for unauthenticated users
 * Allows flight search without login
 */
@Controller
public class PublicController {

    @Autowired
    private UserService userService;

    /**
     * Public flight search - no login required
     */
    @GetMapping("/search-flights")
    public String searchFlights(@RequestParam(required = false) String source,
                                @RequestParam(required = false) String destination,
                                @RequestParam(required = false) String date,
                                Model model) {
        
        if (source != null && destination != null && !source.trim().isEmpty() && !destination.trim().isEmpty()) {
            List<Flight> flights = userService.searchFlights(source, destination);
            model.addAttribute("flights", flights);
            model.addAttribute("source", source);
            model.addAttribute("destination", destination);
            model.addAttribute("date", date);
        }

        return "public-flight-results";
    }
}