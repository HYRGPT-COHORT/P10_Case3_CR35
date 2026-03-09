package com.deloitte.FlightReservationSystem.dao;

import com.deloitte.FlightReservationSystem.model.Booking;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.core.namedparam.MapSqlParameterSource;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import java.util.Optional;

@Repository
public class BookingDao {

    @Autowired
    private NamedParameterJdbcTemplate jdbcTemplate;

    private static final RowMapper<Booking> BOOKING_ROW_MAPPER = new RowMapper<Booking>() {
        @Override
        public Booking mapRow(ResultSet rs, int rowNum) throws SQLException {
            Booking booking = new Booking();
            booking.setBookingId(rs.getLong("booking_id"));
            
            // Handle date conversion
            java.sql.Date bookingDate = rs.getDate("booking_date");
            if (bookingDate != null) {
                booking.setBookingDate(bookingDate.toLocalDate());
            }
            
            java.sql.Date journeyDate = rs.getDate("date_journey");
            if (journeyDate != null) {
                booking.setDateJourney(journeyDate.toLocalDate());
            }
            
            booking.setNoOfSeats(rs.getInt("no_of_seats"));
            booking.setTotalPrice(rs.getDouble("total_price"));
            booking.setBookingStatus(rs.getString("booking_status"));
            booking.setFlightId(rs.getLong("flight_id"));
            booking.setUserId(rs.getLong("user_id"));
            return booking;
        }
    };

    /**
     * Create a new booking
     */
    public Long createBooking(Booking booking) {
        String sql = "INSERT INTO bookings (booking_date, date_journey, no_of_seats, total_price, " +
                     "booking_status, flight_id, user_id) " +
                     "VALUES (:bookingDate, :dateJourney, :noOfSeats, :totalPrice, " +
                     ":bookingStatus, :flightId, :userId)";
        
        MapSqlParameterSource params = new MapSqlParameterSource();
        params.addValue("bookingDate", java.sql.Date.valueOf(booking.getBookingDate()));
        params.addValue("dateJourney", java.sql.Date.valueOf(booking.getDateJourney()));
        params.addValue("noOfSeats", booking.getNoOfSeats());
        params.addValue("totalPrice", booking.getTotalPrice());
        params.addValue("bookingStatus", booking.getBookingStatus());
        params.addValue("flightId", booking.getFlightId());
        params.addValue("userId", booking.getUserId());

        KeyHolder keyHolder = new GeneratedKeyHolder();
        jdbcTemplate.update(sql, params, keyHolder);
        return keyHolder.getKey().longValue();
    }

    /**
     * Find bookings by user ID
     */
    public List<Booking> findByUserId(Long userId) {
        String sql = "SELECT * FROM bookings WHERE user_id = :userId ORDER BY booking_date DESC";
        
        MapSqlParameterSource params = new MapSqlParameterSource();
        params.addValue("userId", userId);

        return jdbcTemplate.query(sql, params, BOOKING_ROW_MAPPER);
    }

    /**
     * Find booking by ID
     */
    public Optional<Booking> findById(Long bookingId) {
        String sql = "SELECT * FROM bookings WHERE booking_id = :bookingId";
        
        MapSqlParameterSource params = new MapSqlParameterSource();
        params.addValue("bookingId", bookingId);

        try {
            Booking booking = jdbcTemplate.queryForObject(sql, params, BOOKING_ROW_MAPPER);
            return Optional.ofNullable(booking);
        } catch (Exception e) {
            return Optional.empty();
        }
    }

    /**
     * Update booking status
     */
    public void updateStatus(Long bookingId, String status) {
        String sql = "UPDATE bookings SET booking_status = :status WHERE booking_id = :bookingId";
        
        MapSqlParameterSource params = new MapSqlParameterSource();
        params.addValue("status", status);
        params.addValue("bookingId", bookingId);

        jdbcTemplate.update(sql, params);
    }

    /**
     * Find all bookings (for admin)
     */
    public List<Booking> findAll() {
        String sql = "SELECT * FROM bookings ORDER BY booking_date DESC";
        return jdbcTemplate.query(sql, BOOKING_ROW_MAPPER);
    }
    
    /**
     * Get bookings by flight ID
     */
    public List<Booking> findByFlightId(Long flightId) {
        String sql = "SELECT * FROM bookings WHERE flight_id = :flightId AND booking_status = 'booked' ORDER BY date_journey ASC";
        MapSqlParameterSource params = new MapSqlParameterSource();
        params.addValue("flightId", flightId);
        return jdbcTemplate.query(sql, params, BOOKING_ROW_MAPPER);
    }
    
    /**
     * Get all flight IDs that have bookings
     */
    public List<Long> findFlightIdsWithBookings() {
        String sql = "SELECT DISTINCT flight_id FROM bookings WHERE booking_status = 'booked'";
        return jdbcTemplate.query(sql, (rs, rowNum) -> rs.getLong("flight_id"));
    }
}