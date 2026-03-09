package com.deloitte.FlightReservationSystem.model;

import java.time.LocalDate;
import java.util.List;

/**
 * DTO for flight booking form
 */
public class BookingRequest {
    private Long flightId;
    private LocalDate dateJourney;
    private List<PassengerRequest> passengers;

    public BookingRequest() {
    }

    public Long getFlightId() {
        return flightId;
    }

    public void setFlightId(Long flightId) {
        this.flightId = flightId;
    }

    public LocalDate getDateJourney() {
        return dateJourney;
    }

    public void setDateJourney(LocalDate dateJourney) {
        this.dateJourney = dateJourney;
    }

    public List<PassengerRequest> getPassengers() {
        return passengers;
    }

    public void setPassengers(List<PassengerRequest> passengers) {
        this.passengers = passengers;
    }
}