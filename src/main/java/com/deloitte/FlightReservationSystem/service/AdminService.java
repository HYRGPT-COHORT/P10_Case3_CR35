package com.deloitte.FlightReservationSystem.service;
import com.deloitte.FlightReservationSystem.config.AppConstants;
import com.deloitte.FlightReservationSystem.dao.BookingDao;
import com.deloitte.FlightReservationSystem.dao.FlightDao;
import com.deloitte.FlightReservationSystem.exception.BusinessException;
import com.deloitte.FlightReservationSystem.model.Booking;
import com.deloitte.FlightReservationSystem.model.Flight;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Service for admin operations (manage flights)
 */
@Service
public class AdminService {

    @Autowired
    private FlightDao flightDao;
    
    @Autowired
    private BookingDao bookingDao;

    /**
     * Add a new flight
     */
    @Transactional
    public Flight addFlight(Flight flight) {
        // Check if flight number already exists
        if (flightDao.findByFlightNumber(flight.getFlightNumber()).isPresent()) {
            throw new BusinessException("Flight number already exists: " + flight.getFlightNumber());
        }

        // Set default capacity if not provided
        if (flight.getCapacity() == null || flight.getCapacity() <= 0) {
            flight.setCapacity(AppConstants.DEFAULT_CAPACITY);
        }

        // Validate flight details
        if (flight.getFlightNumber() == null || flight.getFlightNumber().trim().isEmpty()) {
            throw new BusinessException("Flight number is required");
        }
        if (flight.getSource() == null || flight.getSource().trim().isEmpty()) {
            throw new BusinessException("Source is required");
        }
        if (flight.getDestination() == null || flight.getDestination().trim().isEmpty()) {
            throw new BusinessException("Destination is required");
        }
        if (flight.getPricePerSeat() == null || flight.getPricePerSeat() <= 0) {
            throw new BusinessException("Valid price per seat is required");
        }

        Long flightId = flightDao.addFlight(flight);
        flight.setFlightId(flightId);

        return flight;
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
                .orElseThrow(() -> new BusinessException("Flight not found with ID: " + flightId));
    }
    
    /**
     * Get flight analytics - flights with bookings categorized as upcoming or completed
     */
    public Map<String, Map<Flight, List<Booking>>> getFlightAnalytics() {
        Map<String, Map<Flight, List<Booking>>> analytics = new HashMap<>();
        Map<Flight, List<Booking>> upcomingFlights = new HashMap<>();
        Map<Flight, List<Booking>> completedFlights = new HashMap<>();
        
        LocalDate today = LocalDate.now();
        
        // Get all flight IDs that have bookings
        List<Long> flightIdsWithBookings = bookingDao.findFlightIdsWithBookings();
        
        for (Long flightId : flightIdsWithBookings) {
            Flight flight = flightDao.findById(flightId).orElse(null);
            if (flight != null) {
                List<Booking> bookings = bookingDao.findByFlightId(flightId);
                
                if (!bookings.isEmpty()) {
                    // Categorize based on the earliest journey date
                    LocalDate earliestJourney = bookings.stream()
                            .map(Booking::getDateJourney)
                            .min(LocalDate::compareTo)
                            .orElse(today);
                    
                    if (earliestJourney.isAfter(today) || earliestJourney.isEqual(today)) {
                        upcomingFlights.put(flight, bookings);
                    } else {
                        completedFlights.put(flight, bookings);
                    }
                }
            }
        }
        
        analytics.put("upcoming", upcomingFlights);
        analytics.put("completed", completedFlights);
        
        return analytics;
    }
}