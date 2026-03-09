package com.deloitte.FlightReservationSystem.model;

import java.time.LocalDate;

/**
 * Booking entity mapped to 'bookings' table
 */
public class Booking {
    private Long bookingId;
    private LocalDate bookingDate;
    private LocalDate dateJourney;
    private Integer noOfSeats;
    private Double totalPrice;
    private String bookingStatus; // booked or cancelled
    private Long flightId;
    private Long userId;

    public Booking() {
    }

    public Booking(Long bookingId, LocalDate bookingDate, LocalDate dateJourney,
                   Integer noOfSeats, Double totalPrice, String bookingStatus,
                   Long flightId, Long userId) {
        this.bookingId = bookingId;
        this.bookingDate = bookingDate;
        this.dateJourney = dateJourney;
        this.noOfSeats = noOfSeats;
        this.totalPrice = totalPrice;
        this.bookingStatus = bookingStatus;
        this.flightId = flightId;
        this.userId = userId;
    }

    public Long getBookingId() {
        return bookingId;
    }

    public void setBookingId(Long bookingId) {
        this.bookingId = bookingId;
    }

    public LocalDate getBookingDate() {
        return bookingDate;
    }

    public void setBookingDate(LocalDate bookingDate) {
        this.bookingDate = bookingDate;
    }

    public LocalDate getDateJourney() {
        return dateJourney;
    }

    public void setDateJourney(LocalDate dateJourney) {
        this.dateJourney = dateJourney;
    }

    public Integer getNoOfSeats() {
        return noOfSeats;
    }

    public void setNoOfSeats(Integer noOfSeats) {
        this.noOfSeats = noOfSeats;
    }

    public Double getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(Double totalPrice) {
        this.totalPrice = totalPrice;
    }

    public String getBookingStatus() {
        return bookingStatus;
    }

    public void setBookingStatus(String bookingStatus) {
        this.bookingStatus = bookingStatus;
    }

    public Long getFlightId() {
        return flightId;
    }

    public void setFlightId(Long flightId) {
        this.flightId = flightId;
    }

    public Long getUserId() {
        return userId;
    }

    public void setUserId(Long userId) {
        this.userId = userId;
    }

    @Override
    public String toString() {
        return "Booking{" +
                "bookingId=" + bookingId +
                ", bookingDate=" + bookingDate +
                ", dateJourney=" + dateJourney +
                ", noOfSeats=" + noOfSeats +
                ", totalPrice=" + totalPrice +
                ", bookingStatus='" + bookingStatus + '\'' +
                ", flightId=" + flightId +
                ", userId=" + userId +
                '}';
    }
}