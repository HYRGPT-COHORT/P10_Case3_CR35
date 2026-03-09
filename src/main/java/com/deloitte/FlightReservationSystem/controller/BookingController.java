package com.deloitte.FlightReservationSystem.controller;


import com.deloitte.FlightReservationSystem.config.AppConstants;
import com.deloitte.FlightReservationSystem.model.*;
import com.deloitte.FlightReservationSystem.service.BookingService;
import com.deloitte.FlightReservationSystem.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

/**
 * Controller for booking operations
 */
@Controller
@RequestMapping("/bookings")
public class BookingController {

    @Autowired
    private BookingService bookingService;

    @Autowired
    private UserService userService;

    /**
     * Show booking form for a flight - Step 1: Date and Passenger Count
     */
    @GetMapping("/book/{flightId}")
    public String showBookingForm(@PathVariable Long flightId,
                                  @RequestParam(required = false) String date,
                                  HttpSession session,
                                  Model model) {
        Long userId = (Long) session.getAttribute(AppConstants.SESSION_USER_ID);
        if (userId == null) {
            return "redirect:/login";
        }

        try {
            Flight flight = userService.getFlightById(flightId);
            model.addAttribute("flight", flight);
            
            // Create initial booking request model
            InitialBookingRequest initialBookingRequest = new InitialBookingRequest();
            initialBookingRequest.setFlightId(flightId);
            
            if (date != null && !date.isEmpty()) {
                initialBookingRequest.setDateJourney(LocalDate.parse(date));
            } else {
                initialBookingRequest.setDateJourney(LocalDate.now().plusDays(1));
            }
            
            model.addAttribute("initialBookingRequest", initialBookingRequest);
            
            return "booking-form";
        } catch (Exception e) {
            return "redirect:/user/flights/search";
        }
    }
    
    /**
     * Validate initial booking request and check seat availability - Step 2: Validation
     */
    @PostMapping("/validate")
    public String validateBooking(@Valid @ModelAttribute("initialBookingRequest") InitialBookingRequest request,
                                  BindingResult bindingResult,
                                  HttpSession session,
                                  Model model,
                                  RedirectAttributes redirectAttributes) {
        Long userId = (Long) session.getAttribute(AppConstants.SESSION_USER_ID);
        if (userId == null) {
            return "redirect:/login";
        }
        
        // If validation errors, show the form again
        if (bindingResult.hasErrors()) {
            try {
                Flight flight = userService.getFlightById(request.getFlightId());
                model.addAttribute("flight", flight);
                return "booking-form";
            } catch (Exception e) {
                redirectAttributes.addFlashAttribute("error", "Flight not found");
                return "redirect:/user/flights/search";
            }
        }
        
        try {
            // Check seat availability
            bookingService.validateSeatAvailability(
                request.getFlightId(), 
                request.getDateJourney(), 
                request.getNumberOfPassengers()
            );
            
            // If seats available, proceed to passenger details form
            session.setAttribute("initialBookingRequest", request);
            return "redirect:/bookings/passenger-details/" + request.getFlightId();
            
        } catch (Exception e) {
            // If seats not available or other error, show error message
            try {
                Flight flight = userService.getFlightById(request.getFlightId());
                model.addAttribute("flight", flight);
                model.addAttribute("error", e.getMessage());
                return "booking-form";
            } catch (Exception ex) {
                redirectAttributes.addFlashAttribute("error", e.getMessage());
                return "redirect:/user/flights/search";
            }
        }
    }
    
    /**
     * Show passenger details form - Step 3: Passenger Details
     */
    @GetMapping("/passenger-details/{flightId}")
    public String showPassengerDetailsForm(@PathVariable Long flightId,
                                          HttpSession session,
                                          Model model,
                                          RedirectAttributes redirectAttributes) {
        Long userId = (Long) session.getAttribute(AppConstants.SESSION_USER_ID);
        if (userId == null) {
            return "redirect:/login";
        }
        
        // Get initial booking request from session
        InitialBookingRequest initialRequest = (InitialBookingRequest) session.getAttribute("initialBookingRequest");
        
        if (initialRequest == null || !initialRequest.getFlightId().equals(flightId)) {
            redirectAttributes.addFlashAttribute("error", "Invalid booking session. Please start again.");
            return "redirect:/bookings/book/" + flightId;
        }
        
        try {
            Flight flight = userService.getFlightById(flightId);
            model.addAttribute("flight", flight);
            model.addAttribute("initialRequest", initialRequest);
            
            return "passenger-details-form";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Flight not found");
            return "redirect:/user/flights/search";
        }
    }

    /**
     * Process booking - Step 4: Final Booking
     */
    @PostMapping("/book")
    public String createBooking(@RequestParam Long flightId,
                               @RequestParam List<String> passengerNames,
                               @RequestParam List<String> genders,
                               @RequestParam List<Integer> ages,
                               HttpSession session,
                               RedirectAttributes redirectAttributes) {
        Long userId = (Long) session.getAttribute(AppConstants.SESSION_USER_ID);
        if (userId == null) {
            return "redirect:/login";
        }
        
        // Get initial booking request from session
        InitialBookingRequest initialRequest = (InitialBookingRequest) session.getAttribute("initialBookingRequest");
        
        if (initialRequest == null || !initialRequest.getFlightId().equals(flightId)) {
            redirectAttributes.addFlashAttribute("error", "Invalid booking session. Please start again.");
            return "redirect:/bookings/book/" + flightId;
        }

        try {
            // Create booking request
            BookingRequest bookingRequest = new BookingRequest();
            bookingRequest.setFlightId(flightId);
            bookingRequest.setDateJourney(initialRequest.getDateJourney());

            // Create passenger list - use actual number of passengers submitted (may be less if some were deleted)
            List<PassengerRequest> passengers = new ArrayList<>();
            int actualPassengerCount = passengerNames != null ? passengerNames.size() : 0;
            
            if (actualPassengerCount == 0) {
                redirectAttributes.addFlashAttribute("error", "At least one passenger is required");
                return "redirect:/bookings/passenger-details/" + flightId;
            }
            
            for (int i = 0; i < actualPassengerCount; i++) {
                PassengerRequest passenger = new PassengerRequest();
                passenger.setPassengerName(passengerNames.get(i));
                passenger.setGender(genders.get(i));
                passenger.setAge(ages.get(i));
                passengers.add(passenger);
            }
            bookingRequest.setPassengers(passengers);

            // Create booking
            Booking booking = bookingService.bookFlight(userId, bookingRequest);
            
            // Clear session data
            session.removeAttribute("initialBookingRequest");
            
            redirectAttributes.addFlashAttribute("success", "Booking successful!");
            return "redirect:/bookings/success/" + booking.getBookingId();
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/bookings/passenger-details/" + flightId;
        }
    }

    /**
     * Show booking success page
     */
    @GetMapping("/success/{bookingId}")
    public String bookingSuccess(@PathVariable Long bookingId,
                                 HttpSession session,
                                 Model model) {
        Long userId = (Long) session.getAttribute(AppConstants.SESSION_USER_ID);
        if (userId == null) {
            return "redirect:/login";
        }

        try {
            Booking booking = bookingService.getBookingById(bookingId);
            List<Ticket> tickets = bookingService.getTicketsByBookingId(bookingId);
            Flight flight = userService.getFlightById(booking.getFlightId());

            model.addAttribute("booking", booking);
            model.addAttribute("tickets", tickets);
            model.addAttribute("flight", flight);

            return "booking-success";
        } catch (Exception e) {
            return "redirect:/bookings/my-bookings";
        }
    }

    /**
     * View user's bookings
     */
    @GetMapping("/my-bookings")
    public String myBookings(HttpSession session, Model model) {
        Long userId = (Long) session.getAttribute(AppConstants.SESSION_USER_ID);
        if (userId == null) {
            return "redirect:/login";
        }

        List<Booking> bookings = bookingService.getUserBookings(userId);
        model.addAttribute("bookings", bookings);

        return "my-bookings";
    }

    /**
     * View ticket details
     */
    @GetMapping("/ticket/{pnrNo}")
    public String ticketDetails(@PathVariable Long pnrNo,
                                HttpSession session,
                                Model model) {
        Long userId = (Long) session.getAttribute(AppConstants.SESSION_USER_ID);
        if (userId == null) {
            return "redirect:/login";
        }

        try {
            Ticket ticket = userService.getTicketByPnr(pnrNo);
            Booking booking = bookingService.getBookingById(ticket.getBookingId());
            Flight flight = userService.getFlightById(booking.getFlightId());

            model.addAttribute("ticket", ticket);
            model.addAttribute("booking", booking);
            model.addAttribute("flight", flight);

            return "ticket-details";
        } catch (Exception e) {
            return "redirect:/bookings/my-bookings";
        }
    }

    /**
     * Cancel booking
     */
    @PostMapping("/cancel/{bookingId}")
    public String cancelBooking(@PathVariable Long bookingId,
                                HttpSession session,
                                RedirectAttributes redirectAttributes) {
        Long userId = (Long) session.getAttribute(AppConstants.SESSION_USER_ID);
        if (userId == null) {
            return "redirect:/login";
        }

        try {
            bookingService.cancelBooking(bookingId, userId);
            redirectAttributes.addFlashAttribute("success", "Booking cancelled successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }

        return "redirect:/bookings/my-bookings";
    }

    /**
     * Cancel single ticket
     */
    @PostMapping("/cancel-ticket/{pnrNo}")
    public String cancelTicket(@PathVariable Long pnrNo,
                               HttpSession session,
                               RedirectAttributes redirectAttributes) {
        Long userId = (Long) session.getAttribute(AppConstants.SESSION_USER_ID);
        if (userId == null) {
            return "redirect:/login";
        }

        try {
            bookingService.cancelTicket(pnrNo, userId);
            redirectAttributes.addFlashAttribute("success", "Ticket cancelled successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }

        return "redirect:/bookings/my-bookings";
    }
}