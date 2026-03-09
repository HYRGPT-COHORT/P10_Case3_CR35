package com.deloitte.FlightReservationSystem.service;

import com.deloitte.FlightReservationSystem.dao.FlightDao;
import com.deloitte.FlightReservationSystem.dao.TicketDao;
import com.deloitte.FlightReservationSystem.exception.ResourceNotFoundException;
import com.deloitte.FlightReservationSystem.model.Flight;
import com.deloitte.FlightReservationSystem.model.Ticket;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.List;

/**
 * Service for user operations (search flights, view tickets)
 */
@Service
public class UserService {

    @Autowired
    private FlightDao flightDao;

    @Autowired
    private TicketDao ticketDao;

    /**
     * Search flights by source and destination
     */
    public List<Flight> searchFlights(String source, String destination) {
        if (source == null || source.trim().isEmpty()) {
            throw new IllegalArgumentException("Source is required");
        }
        if (destination == null || destination.trim().isEmpty()) {
            throw new IllegalArgumentException("Destination is required");
        }

        return flightDao.findBySourceAndDestination(source, destination);
    }

    /**
     * Get all flights
     */
    public List<Flight> getAllFlights() {
        return flightDao.findAll();
    }

    /**
     * Get flight by ID
     */
    public Flight getFlightById(Long flightId) {
        return flightDao.findById(flightId)
                .orElseThrow(() -> new ResourceNotFoundException("Flight not found with ID: " + flightId));
    }

    /**
     * Get ticket details by PNR
     */
    public Ticket getTicketByPnr(Long pnrNo) {
        return ticketDao.findByPnrNo(pnrNo)
                .orElseThrow(() -> new ResourceNotFoundException("Ticket not found with PNR: " + pnrNo));
    }

    /**
     * Get available seats for a flight on a specific date
     */
    public int getAvailableSeats(Long flightId, LocalDate dateJourney) {
        Flight flight = getFlightById(flightId);
        int bookedSeats = ticketDao.countBookedTicketsForFlight(flightId, dateJourney);
        return flight.getCapacity() - bookedSeats;
    }
}