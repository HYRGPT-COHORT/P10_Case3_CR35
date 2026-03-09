package com.deloitte.FlightReservationSystem.service;


import com.deloitte.FlightReservationSystem.config.AppConstants;
import com.deloitte.FlightReservationSystem.dao.BookingDao;
import com.deloitte.FlightReservationSystem.dao.FlightDao;
import com.deloitte.FlightReservationSystem.dao.TicketDao;
import com.deloitte.FlightReservationSystem.exception.BusinessException;
import com.deloitte.FlightReservationSystem.exception.ResourceNotFoundException;
import com.deloitte.FlightReservationSystem.model.*;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

/**
 * Service for booking operations (create, cancel bookings and tickets)
 * Uses @Transactional to ensure data consistency
 */
@Service
public class BookingService {

    private static final Logger logger = LoggerFactory.getLogger(BookingService.class);

    @Autowired
    private BookingDao bookingDao;

    @Autowired
    private TicketDao ticketDao;

    @Autowired
    private FlightDao flightDao;

    /**
     * Book a flight with multiple passengers
     * Creates booking and generates tickets for all passengers
     */
    @Transactional
    public Booking bookFlight(Long userId, BookingRequest request) {
        logger.info("Creating booking for user ID: {} for flight ID: {} on {}", 
                    userId, request.getFlightId(), request.getDateJourney());
        
        // Validate flight exists
        Flight flight = flightDao.findById(request.getFlightId())
                .orElseThrow(() -> {
                    logger.error("Flight not found with ID: {}", request.getFlightId());
                    return new ResourceNotFoundException("Flight not found");
                });

        // Validate journey date is not in the past
        if (request.getDateJourney().isBefore(LocalDate.now())) {
            logger.warn("Booking failed - Journey date {} is in the past", request.getDateJourney());
            throw new BusinessException("Journey date cannot be in the past");
        }

        // Validate passengers
        if (request.getPassengers() == null || request.getPassengers().isEmpty()) {
            logger.warn("Booking failed - No passengers provided");
            throw new BusinessException("At least one passenger is required");
        }

        int requestedSeats = request.getPassengers().size();

        // Check seat availability
        int bookedSeats = ticketDao.countBookedTicketsForFlight(flight.getFlightId(), request.getDateJourney());
        int availableSeats = flight.getCapacity() - bookedSeats;

        if (availableSeats < requestedSeats) {
            logger.warn("Booking failed - Insufficient seats. Available: {}, Requested: {}", 
                       availableSeats, requestedSeats);
            throw new BusinessException("Not enough seats available. Available: " + availableSeats + 
                                       ", Requested: " + requestedSeats);
        }

        // Calculate total price
        double totalPrice = flight.getPricePerSeat() * requestedSeats;

        // Create booking
        Booking booking = new Booking();
        booking.setBookingDate(LocalDate.now());
        booking.setDateJourney(request.getDateJourney());
        booking.setNoOfSeats(requestedSeats);
        booking.setTotalPrice(totalPrice);
        booking.setBookingStatus(AppConstants.STATUS_BOOKED);
        booking.setFlightId(flight.getFlightId());
        booking.setUserId(userId);

        Long bookingId = bookingDao.createBooking(booking);
        booking.setBookingId(bookingId);

        // Generate seat numbers
        List<String> occupiedSeats = ticketDao.getOccupiedSeats(flight.getFlightId(), request.getDateJourney());
        List<String> assignedSeats = assignSeats(flight.getCapacity(), occupiedSeats, requestedSeats);

        // Create tickets for each passenger
        List<Ticket> tickets = new ArrayList<>();
        for (int i = 0; i < request.getPassengers().size(); i++) {
            PassengerRequest passenger = request.getPassengers().get(i);
            
            Ticket ticket = new Ticket();
            ticket.setPassengerName(passenger.getPassengerName());
            ticket.setGender(passenger.getGender());
            ticket.setAge(passenger.getAge());
            ticket.setDateOfJourney(request.getDateJourney());
            ticket.setSeatNo(assignedSeats.get(i));
            ticket.setBookingId(bookingId);
            ticket.setTicketStatus(AppConstants.TICKET_BOOKED);
            
            tickets.add(ticket);
        }

        ticketDao.createTickets(tickets);

        logger.info("Booking created successfully with ID: {} for {} passengers", bookingId, requestedSeats);
        return booking;
    }

    /**
     * Assign seat numbers based on availability
     */
    private List<String> assignSeats(int capacity, List<String> occupiedSeats, int requestedSeats) {
        List<String> assignedSeats = new ArrayList<>();
        
        for (int i = 1; i <= capacity && assignedSeats.size() < requestedSeats; i++) {
            String seatNo = "S" + i;
            if (!occupiedSeats.contains(seatNo)) {
                assignedSeats.add(seatNo);
            }
        }
        
        return assignedSeats;
    }

    /**
     * Get all bookings for a user
     */
    public List<Booking> getUserBookings(Long userId) {
        return bookingDao.findByUserId(userId);
    }

    /**
     * Get booking by ID
     */
    public Booking getBookingById(Long bookingId) {
        return bookingDao.findById(bookingId)
                .orElseThrow(() -> new ResourceNotFoundException("Booking not found with ID: " + bookingId));
    }

    /**
     * Get tickets for a booking
     */
    public List<Ticket> getTicketsByBookingId(Long bookingId) {
        return ticketDao.findByBookingId(bookingId);
    }

    /**
     * Cancel entire booking (all tickets)
     */
    @Transactional
    public void cancelBooking(Long bookingId, Long userId) {
        // Verify booking exists and belongs to user
        Booking booking = bookingDao.findById(bookingId)
                .orElseThrow(() -> new ResourceNotFoundException("Booking not found"));

        if (!booking.getUserId().equals(userId)) {
            throw new BusinessException("You can only cancel your own bookings");
        }

        if (AppConstants.STATUS_CANCELLED.equals(booking.getBookingStatus())) {
            throw new BusinessException("Booking is already cancelled");
        }

        // Cancel all tickets
        List<Ticket> tickets = ticketDao.findByBookingId(bookingId);
        for (Ticket ticket : tickets) {
            if (AppConstants.TICKET_BOOKED.equals(ticket.getTicketStatus())) {
                ticketDao.cancelTicket(ticket.getPnrNo());
            }
        }

        // Update booking status
        bookingDao.updateStatus(bookingId, AppConstants.STATUS_CANCELLED);
    }

    /**
     * Cancel a single ticket
     */
    @Transactional
    public void cancelTicket(Long pnrNo, Long userId) {
        // Verify ticket exists
        Ticket ticket = ticketDao.findByPnrNo(pnrNo)
                .orElseThrow(() -> new ResourceNotFoundException("Ticket not found with PNR: " + pnrNo));

        // Verify booking belongs to user
        Booking booking = bookingDao.findById(ticket.getBookingId())
                .orElseThrow(() -> new ResourceNotFoundException("Booking not found"));

        if (!booking.getUserId().equals(userId)) {
            throw new BusinessException("You can only cancel your own tickets");
        }

        if (AppConstants.TICKET_CANCELLED.equals(ticket.getTicketStatus())) {
            throw new BusinessException("Ticket is already cancelled");
        }

        // Cancel the ticket
        ticketDao.cancelTicket(pnrNo);

        // Check if all tickets are cancelled, then cancel booking
        List<Ticket> allTickets = ticketDao.findByBookingId(booking.getBookingId());
        boolean allCancelled = allTickets.stream()
                .allMatch(t -> AppConstants.TICKET_CANCELLED.equals(t.getTicketStatus()));

        if (allCancelled) {
            bookingDao.updateStatus(booking.getBookingId(), AppConstants.STATUS_CANCELLED);
        }
    }

    /**
     * Get all bookings (for admin)
     */
    public List<Booking> getAllBookings() {
        return bookingDao.findAll();
    }
    
    /**
     * Check seat availability for a flight on a specific journey date
     * @return number of available seats
     */
    public int checkSeatAvailability(Long flightId, LocalDate journeyDate) {
        Flight flight = flightDao.findById(flightId)
                .orElseThrow(() -> new ResourceNotFoundException("Flight not found"));
        
        int bookedSeats = ticketDao.countBookedTicketsForFlight(flightId, journeyDate);
        return flight.getCapacity() - bookedSeats;
    }
    
    /**
     * Validate if requested seats are available
     * @throws BusinessException if seats not available
     */
    public void validateSeatAvailability(Long flightId, LocalDate journeyDate, int requestedSeats) {
        int availableSeats = checkSeatAvailability(flightId, journeyDate);
        
        if (availableSeats < requestedSeats) {
            throw new BusinessException("Not enough seats available. Available seats: " + availableSeats + 
                                       ", Requested: " + requestedSeats);
        }
    }
}