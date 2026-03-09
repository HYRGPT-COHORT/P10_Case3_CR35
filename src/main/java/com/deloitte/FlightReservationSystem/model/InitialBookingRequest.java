package com.deloitte.FlightReservationSystem.model;

import org.springframework.format.annotation.DateTimeFormat;
import javax.validation.constraints.*;
import java.time.LocalDate;

/**
 * DTO for initial booking request (journey date and passenger count)
 */
public class InitialBookingRequest {

    @NotNull(message = "Flight ID is required")
    private Long flightId;

    @NotNull(message = "Journey date is required")
    @Future(message = "Journey date must be in the future")
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate dateJourney;

    @NotNull(message = "Number of passengers is required")
    @Min(value = 1, message = "At least 1 passenger is required")
    @Max(value = 5, message = "Maximum 5 passengers allowed per booking")
    private Integer numberOfPassengers;

    // Getters and Setters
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

    public Integer getNumberOfPassengers() {
        return numberOfPassengers;
    }

    public void setNumberOfPassengers(Integer numberOfPassengers) {
        this.numberOfPassengers = numberOfPassengers;
    }
}
