package com.deloitte.FlightReservationSystem.dao;


import com.deloitte.FlightReservationSystem.model.Ticket;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.core.namedparam.MapSqlParameterSource;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.jdbc.core.namedparam.SqlParameterSource;
import org.springframework.jdbc.core.namedparam.SqlParameterSourceUtils;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Repository
public class TicketDao {

    @Autowired
    private NamedParameterJdbcTemplate jdbcTemplate;

    private static final RowMapper<Ticket> TICKET_ROW_MAPPER = new RowMapper<Ticket>() {
        @Override
        public Ticket mapRow(ResultSet rs, int rowNum) throws SQLException {
            Ticket ticket = new Ticket();
            ticket.setPnrNo(rs.getLong("pnr_no"));
            ticket.setPassengerName(rs.getString("passenger_name"));
            ticket.setGender(rs.getString("gender"));
            ticket.setAge(rs.getInt("age"));
            
            // Handle date conversion
            java.sql.Date journeyDate = rs.getDate("date_of_journey");
            if (journeyDate != null) {
                ticket.setDateOfJourney(journeyDate.toLocalDate());
            }
            
            ticket.setSeatNo(rs.getString("seatNo"));
            ticket.setBookingId(rs.getLong("booking_id"));
            ticket.setTicketStatus(rs.getString("ticket_status"));
            return ticket;
        }
    };

    /**
     * Create multiple tickets (batch insert)
     */
    public int[] createTickets(List<Ticket> tickets) {
        String sql = "INSERT INTO tickets (passenger_name, gender, age, date_of_journey, seatNo, " +
                     "booking_id, ticket_status) " +
                     "VALUES (:passengerName, :gender, :age, :dateOfJourney, :seatNo, " +
                     ":bookingId, :ticketStatus)";
        
        SqlParameterSource[] batch = SqlParameterSourceUtils.createBatch(tickets.toArray());
        
        // Manual conversion for dates
        for (int i = 0; i < batch.length; i++) {
            MapSqlParameterSource params = new MapSqlParameterSource();
            params.addValue("passengerName", tickets.get(i).getPassengerName());
            params.addValue("gender", tickets.get(i).getGender());
            params.addValue("age", tickets.get(i).getAge());
            params.addValue("dateOfJourney", java.sql.Date.valueOf(tickets.get(i).getDateOfJourney()));
            params.addValue("seatNo", tickets.get(i).getSeatNo());
            params.addValue("bookingId", tickets.get(i).getBookingId());
            params.addValue("ticketStatus", tickets.get(i).getTicketStatus());
            batch[i] = params;
        }

        return jdbcTemplate.batchUpdate(sql, batch);
    }

    /**
     * Find tickets by booking ID
     */
    public List<Ticket> findByBookingId(Long bookingId) {
        String sql = "SELECT * FROM tickets WHERE booking_id = :bookingId";
        
        MapSqlParameterSource params = new MapSqlParameterSource();
        params.addValue("bookingId", bookingId);

        return jdbcTemplate.query(sql, params, TICKET_ROW_MAPPER);
    }

    /**
     * Find ticket by PNR number
     */
    public Optional<Ticket> findByPnrNo(Long pnrNo) {
        String sql = "SELECT * FROM tickets WHERE pnr_no = :pnrNo";
        
        MapSqlParameterSource params = new MapSqlParameterSource();
        params.addValue("pnrNo", pnrNo);

        try {
            Ticket ticket = jdbcTemplate.queryForObject(sql, params, TICKET_ROW_MAPPER);
            return Optional.ofNullable(ticket);
        } catch (Exception e) {
            return Optional.empty();
        }
    }

    /**
     * Cancel a ticket by PNR number
     */
    public void cancelTicket(Long pnrNo) {
        String sql = "UPDATE tickets SET ticket_status = 'cancelled' WHERE pnr_no = :pnrNo";
        
        MapSqlParameterSource params = new MapSqlParameterSource();
        params.addValue("pnrNo", pnrNo);

        jdbcTemplate.update(sql, params);
    }

    /**
     * Count booked tickets for a flight on a specific journey date
     */
    public int countBookedTicketsForFlight(Long flightId, LocalDate dateJourney) {
        String sql = "SELECT COUNT(*) FROM tickets t " +
                     "JOIN bookings b ON t.booking_id = b.booking_id " +
                     "WHERE b.flight_id = :flightId AND t.date_of_journey = :dateJourney " +
                     "AND t.ticket_status = 'booked'";
        
        MapSqlParameterSource params = new MapSqlParameterSource();
        params.addValue("flightId", flightId);
        params.addValue("dateJourney", java.sql.Date.valueOf(dateJourney));

        Integer count = jdbcTemplate.queryForObject(sql, params, Integer.class);
        return count != null ? count : 0;
    }

    /**
     * Get list of occupied seat numbers for a flight on a specific date
     */
    public List<String> getOccupiedSeats(Long flightId, LocalDate dateJourney) {
        String sql = "SELECT t.seatNo FROM tickets t " +
                     "JOIN bookings b ON t.booking_id = b.booking_id " +
                     "WHERE b.flight_id = :flightId AND t.date_of_journey = :dateJourney " +
                     "AND t.ticket_status = 'booked'";
        
        MapSqlParameterSource params = new MapSqlParameterSource();
        params.addValue("flightId", flightId);
        params.addValue("dateJourney", java.sql.Date.valueOf(dateJourney));

        return jdbcTemplate.queryForList(sql, params, String.class);
    }
}