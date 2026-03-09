package com.deloitte.FlightReservationSystem.model;

import java.time.LocalDate;

/**
 * Ticket entity mapped to 'tickets' table
 */
public class Ticket {
    private Long pnrNo;
    private String passengerName;
    private String gender; // MALE, FEMALE, OTHER
    private Integer age;
    private LocalDate dateOfJourney;
    private String seatNo;
    private Long bookingId;
    private String ticketStatus; // booked or cancelled

    public Ticket() {
    }

    public Ticket(Long pnrNo, String passengerName, String gender, Integer age,
                  LocalDate dateOfJourney, String seatNo, Long bookingId, String ticketStatus) {
        this.pnrNo = pnrNo;
        this.passengerName = passengerName;
        this.gender = gender;
        this.age = age;
        this.dateOfJourney = dateOfJourney;
        this.seatNo = seatNo;
        this.bookingId = bookingId;
        this.ticketStatus = ticketStatus;
    }

    public Long getPnrNo() {
        return pnrNo;
    }

    public void setPnrNo(Long pnrNo) {
        this.pnrNo = pnrNo;
    }

    public String getPassengerName() {
        return passengerName;
    }

    public void setPassengerName(String passengerName) {
        this.passengerName = passengerName;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public Integer getAge() {
        return age;
    }

    public void setAge(Integer age) {
        this.age = age;
    }

    public LocalDate getDateOfJourney() {
        return dateOfJourney;
    }

    public void setDateOfJourney(LocalDate dateOfJourney) {
        this.dateOfJourney = dateOfJourney;
    }

    public String getSeatNo() {
        return seatNo;
    }

    public void setSeatNo(String seatNo) {
        this.seatNo = seatNo;
    }

    public Long getBookingId() {
        return bookingId;
    }

    public void setBookingId(Long bookingId) {
        this.bookingId = bookingId;
    }

    public String getTicketStatus() {
        return ticketStatus;
    }

    public void setTicketStatus(String ticketStatus) {
        this.ticketStatus = ticketStatus;
    }

    @Override
    public String toString() {
        return "Ticket{" +
                "pnrNo=" + pnrNo +
                ", passengerName='" + passengerName + '\'' +
                ", gender='" + gender + '\'' +
                ", age=" + age +
                ", dateOfJourney=" + dateOfJourney +
                ", seatNo='" + seatNo + '\'' +
                ", bookingId=" + bookingId +
                ", ticketStatus='" + ticketStatus + '\'' +
                '}';
    }
}