<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.deloitte.FlightReservationSystem.model.Booking, com.deloitte.FlightReservationSystem.model.Flight, com.deloitte.FlightReservationSystem.model.Ticket, java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <title>Booking Success</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        html { height: 100%; }
        body { 
            font-family: Arial, sans-serif; 
            background: #f5f5f5; 
            min-height: 100vh;
            position: relative;
            padding-bottom: 90px;
        }
        .navbar { background: #33CCFF; color: white; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
        .navbar h1 { font-size: 24px; }
        .navbar a { color: white; text-decoration: none; margin-left: 20px; }
        .container { max-width: 900px; margin: 40px auto; padding: 0 20px; }
        .success-card { background: white; padding: 40px; border-radius: 10px; text-align: center; margin-bottom: 20px; }
        .success-card h2 { color: #28a745; margin-bottom: 20px; }
        .cancelled-card h2 { color: #dc3545; }
        .success-icon { font-size: 80px; color: #28a745; margin-bottom: 20px; }
        .cancelled-icon { font-size: 80px; color: #dc3545; margin-bottom: 20px; }
        .booking-details { background: white; padding: 30px; border-radius: 10px; margin-bottom: 20px; }
        .detail-row { display: flex; justify-content: space-between; padding: 10px 0; border-bottom: 1px solid #ddd; }
        .status-badge { padding: 8px 16px; border-radius: 5px; font-weight: bold; display: inline-block; margin-bottom: 10px; }
        .status-booked { background: #d4edda; color: #155724; }
        .status-cancelled { background: #f8d7da; color: #721c24; }
        .tickets-section { background: white; padding: 30px; border-radius: 10px; margin-bottom: 20px; }
        .ticket-card {  background: #33CCFF;  padding: 15px; margin-bottom: 10px; border-radius: 5px; border-left: 4px solid #33CCFF; }
        .btn { display: inline-block; padding: 12px 30px; background: #667eea; color: white; text-decoration: none; border-radius: 5px; margin-top: 20px; }
        .btn:hover { background: #00A9E0; }
        .footer {
            background: #2c3e50;
            color: white;
            text-align: center;
            padding: 20px;
            position: absolute;
            left: 0;
            bottom: 0;
            width: 100%;
            margin-top: 0 !important;
        }
    </style>
</head>
<body>
    <div class="navbar">
        <a href="<%= request.getContextPath() %>/logout" style="color: white; text-decoration: none;">
            <h1>☁️ Sky High</h1>
        </a>
        <div>
            <a href="<%= request.getContextPath() %>/user/dashboard">Dashboard</a>
            <a href="<%= request.getContextPath() %>/bookings/my-bookings">My Bookings</a>
            <a href="<%= request.getContextPath() %>/logout">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <% 
            Booking booking = (Booking) request.getAttribute("booking");
            Flight flight = (Flight) request.getAttribute("flight");
            List<Ticket> tickets = (List<Ticket>) request.getAttribute("tickets");
            boolean isCancelled = booking != null && "cancelled".equalsIgnoreCase(booking.getBookingStatus());
        %>
        
        <div class="<%= isCancelled ? "success-card cancelled-card" : "success-card" %>">
            <div class="<%= isCancelled ? "cancelled-icon" : "success-icon" %>"><%= isCancelled ? "✗" : "✓" %></div>
            <h2><%= isCancelled ? "Booking Cancelled" : "Booking Successful!" %></h2>
            <p><%= isCancelled ? "This booking has been cancelled." : "Your flight has been booked successfully. Save your PNR numbers for future reference." %></p>
        </div>
        
        <div class="booking-details">
            <h3>Booking Details</h3>
            <div class="detail-row">
                <strong>Status:</strong>
                <span class="status-badge <%= isCancelled ? "status-cancelled" : "status-booked" %>">
                    <%= booking != null ? booking.getBookingStatus().toUpperCase() : "" %>
                </span>
            </div>
            <div class="detail-row">
                <strong>Booking ID:</strong>
                <span><%= booking != null ? booking.getBookingId() : "" %></span>
            </div>
            <div class="detail-row">
                <strong>Flight Number:</strong>
                <span><%= flight != null ? flight.getFlightNumber() : "" %></span>
            </div>
            <div class="detail-row">
                <strong>Route:</strong>
                <span><%= flight != null ? flight.getSource() + " → " + flight.getDestination() : "" %></span>
            </div>
            <div class="detail-row">
                <strong>Journey Date:</strong>
                <span><%= booking != null ? booking.getDateJourney() : "" %></span>
            </div>
            <div class="detail-row">
                <strong>Number of Passengers:</strong>
                <span><%= booking != null ? booking.getNoOfSeats() : "" %></span>
            </div>
            <div class="detail-row">
                <strong>Total Amount:</strong>
                <span style="color: #33CCFF; font-size: 20px; font-weight: bold;">₹<%= booking != null ? booking.getTotalPrice() : "" %></span>
            </div>
        </div>
        
        <div class="tickets-section">
            <h3>Your Tickets</h3>
            <% 
                if (tickets != null && !tickets.isEmpty()) {
                    for (Ticket ticket : tickets) {
            %>
                <div class="ticket-card">
                    <strong>PNR: <%= ticket.getPnrNo() %></strong> | 
                    Passenger: <%= ticket.getPassengerName().toUpperCase() %> | 
                    Seat: <%= ticket.getSeatNo() %> | 
                    Gender: <%= ticket.getGender() %> | 
                    Age: <%= ticket.getAge() %>
                </div>
            <% 
                    }
                }
            %>
        </div>
        
        <div style="text-align: center;">
            <a href="<%= request.getContextPath() %>/bookings/my-bookings" class="btn">View All My Bookings</a>
            <a href="<%= request.getContextPath() %>/user/flights/search" class="btn">Search More Flights</a>
        </div>
    </div>

</body>
</html>