<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.deloitte.FlightReservationSystem.model.Flight" %>
<!DOCTYPE html>
<html>
<head>
    <title>Flight Results</title>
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
        .navbar { background: #62B5E5; color: white; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
        .navbar h1 { font-size: 24px; }
        .navbar a { color: white; text-decoration: none; margin-left: 20px; }
        .container { max-width: 1200px; margin: 40px auto; padding: 0 20px; }
        .header { background: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; }
        .flight-card { background: white; padding: 20px; margin-bottom: 20px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); display: flex; justify-content: space-between; align-items: center; }
        .flight-info h3 { color: #333; margin-bottom: 10px; }
        .flight-details { color: #666; }
        .flight-details span { display: inline-block; margin-right: 20px; }
        .flight-price { font-size: 24px; color: #62B5E5; font-weight: bold; }
        .btn { padding: 10px 20px; background: #62B5E5; color: white; text-decoration: none; border-radius: 5px; display: inline-block; }
        .btn:hover { background: #00A9E0; }
        .no-results { background: white; padding: 40px; text-align: center; border-radius: 10px; }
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
            <a href="<%= request.getContextPath() %>/user/flights/search">Search Again</a>
            <a href="<%= request.getContextPath() %>/logout">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <div class="header">
            <h2>Search Results</h2>
            <% 
                String source = (String) request.getAttribute("source");
                String destination = (String) request.getAttribute("destination");
                if (source != null && destination != null && !source.isEmpty() && !destination.isEmpty()) {
            %>
                <p>Showing flights from <strong><%= source %></strong> to <strong><%= destination %></strong></p>
            <% } %>
        </div>
        
        <% 
            List<Flight> flights = (List<Flight>) request.getAttribute("flights");
            if (flights != null && !flights.isEmpty()) {
                for (Flight flight : flights) {
        %>
                    <div class="flight-card">
                        <div class="flight-info">
                            <h3><%= flight.getFlightNumber() %></h3>
                            <div class="flight-details">
                                <span>🛫 <%= flight.getSource() %></span>
                                <span>→</span>
                                <span>🛬 <%= flight.getDestination() %></span>
                            </div>
                            <div class="flight-details">
                                <span>Departure: <%= flight.getDepartureTime() %></span>
                                <span>Arrival: <%= flight.getArrivalTime() %></span>
                            </div>
                        </div>
                        <div style="text-align: center;">
                            <div class="flight-price">₹<%= flight.getPricePerSeat() %></div>
                            <p style="color: #666; margin: 10px 0;">per seat</p>
                            <a href="<%= request.getContextPath() %>/bookings/book/<%= flight.getFlightId() %>" class="btn">Book Now</a>
                        </div>
                    </div>
        <% 
                }
            } else {
        %>
                <div class="no-results">
                    <h3>No Flights Found</h3>
                    <p>Sorry, no flights match your search criteria.</p>
                    <a href="<%= request.getContextPath() %>/user/flights/search" class="btn" style="margin-top: 20px;">Search Again</a>
                </div>
        <% } %>
    </div>
    
</body>
</html>