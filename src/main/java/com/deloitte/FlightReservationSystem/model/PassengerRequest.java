package com.deloitte.FlightReservationSystem.model;


/**
 * DTO for passenger details in booking form
 */
public class PassengerRequest {
    private String passengerName;
    private String gender;
    private Integer age;

    public PassengerRequest() {
    }

    public PassengerRequest(String passengerName, String gender, Integer age) {
        this.passengerName = passengerName;
        this.gender = gender;
        this.age = age;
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
}