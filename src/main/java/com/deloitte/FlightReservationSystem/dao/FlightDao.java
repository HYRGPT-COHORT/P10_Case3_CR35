package com.deloitte.FlightReservationSystem.dao;

import com.deloitte.FlightReservationSystem.model.Flight;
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
public class FlightDao {

    @Autowired
    private NamedParameterJdbcTemplate jdbcTemplate;

    private static final RowMapper<Flight> FLIGHT_ROW_MAPPER = new RowMapper<Flight>() {
        @Override
        public Flight mapRow(ResultSet rs, int rowNum) throws SQLException {
            Flight flight = new Flight();
            flight.setFlightId(rs.getLong("flightId"));
            flight.setFlightNumber(rs.getString("flightNumber"));
            flight.setSource(rs.getString("source"));
            flight.setDestination(rs.getString("destination"));
            flight.setDepartureTime(rs.getString("departureTime"));
            flight.setArrivalTime(rs.getString("arrivalTime"));
            flight.setCapacity(rs.getInt("capacity"));
            flight.setPricePerSeat(rs.getDouble("pricePerSeat"));
            return flight;
        }
    };

    /**
     * Add a new flight
     */
    public Long addFlight(Flight flight) {
        String sql = "INSERT INTO flights (flightNumber, source, destination, departureTime, " +
                     "arrivalTime, capacity, pricePerSeat) " +
                     "VALUES (:flightNumber, :source, :destination, :departureTime, " +
                     ":arrivalTime, :capacity, :pricePerSeat)";
        
        MapSqlParameterSource params = new MapSqlParameterSource();
        params.addValue("flightNumber", flight.getFlightNumber());
        params.addValue("source", flight.getSource());
        params.addValue("destination", flight.getDestination());
        params.addValue("departureTime", flight.getDepartureTime());
        params.addValue("arrivalTime", flight.getArrivalTime());
        params.addValue("capacity", flight.getCapacity());
        params.addValue("pricePerSeat", flight.getPricePerSeat());

        KeyHolder keyHolder = new GeneratedKeyHolder();
        jdbcTemplate.update(sql, params, keyHolder);
        return keyHolder.getKey().longValue();
    }

    /**
     * Find flights by source and destination
     */
    public List<Flight> findBySourceAndDestination(String source, String destination) {
        String sql = "SELECT * FROM flights WHERE source = :source AND destination = :destination";
        
        MapSqlParameterSource params = new MapSqlParameterSource();
        params.addValue("source", source);
        params.addValue("destination", destination);

        return jdbcTemplate.query(sql, params, FLIGHT_ROW_MAPPER);
    }

    /**
     * Find all flights
     */
    public List<Flight> findAll() {
        String sql = "SELECT * FROM flights ORDER BY flightId DESC";
        return jdbcTemplate.query(sql, FLIGHT_ROW_MAPPER);
    }

    /**
     * Find flight by ID
     */
    public Optional<Flight> findById(Long flightId) {
        String sql = "SELECT * FROM flights WHERE flightId = :flightId";
        
        MapSqlParameterSource params = new MapSqlParameterSource();
        params.addValue("flightId", flightId);

        try {
            Flight flight = jdbcTemplate.queryForObject(sql, params, FLIGHT_ROW_MAPPER);
            return Optional.ofNullable(flight);
        } catch (Exception e) {
            return Optional.empty();
        }
    }

    /**
     * Find flight by flight number
     */
    public Optional<Flight> findByFlightNumber(String flightNumber) {
        String sql = "SELECT * FROM flights WHERE flightNumber = :flightNumber";
        
        MapSqlParameterSource params = new MapSqlParameterSource();
        params.addValue("flightNumber", flightNumber);

        try {
            Flight flight = jdbcTemplate.queryForObject(sql, params, FLIGHT_ROW_MAPPER);
            return Optional.ofNullable(flight);
        } catch (Exception e) {
            return Optional.empty();
        }
    }
}