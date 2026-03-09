<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.deloitte.FlightReservationSystem.model.Flight" %>
<!DOCTYPE html>
<html>
<head>
    <title>All Flights - Admin</title>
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
        .container { max-width: 1200px; margin: 40px auto; padding: 0 20px; }
        .header { background: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; display: flex; justify-content: space-between; align-items: center; }
        .btn { padding: 10px 20px; background: #33CCFF; color: white; text-decoration: none; border-radius: 5px; }
        .btn:hover { background: #00A9E0; }
        table { width: 100%; background: white; border-radius: 10px; overflow: hidden; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        th, td { padding: 15px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #33CCFF; color: white; }
        tr:hover { background: #f5f5f5; }
        .alert { padding: 10px; margin-bottom: 20px; border-radius: 5px; }
        .alert-success { background: #d4edda; color: #155724; }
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
            <h1>☁️ Sky High - Admin</h1>
        </a>
        <div>
            <a href="<%= request.getContextPath() %>/admin/dashboard">Dashboard</a>
            <a href="<%= request.getContextPath() %>/logout">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <div class="header">
            <h2>All Flights</h2>
            <a href="<%= request.getContextPath() %>/admin/flights/new" class="btn">+ Add New Flight</a>
        </div>
        
        <% String success = (String) request.getAttribute("success"); %>
        <% if (success != null && !success.isEmpty()) { %>
            <div class="alert alert-success"><%= success %></div>
        <% } %>
        
        <% 
            List<Flight> flights = (List<Flight>) request.getAttribute("flights");
            if (flights != null && !flights.isEmpty()) {
        %>
                <table>
                    <thead>
                        <tr>
                            <th>Flight ID</th>
                            <th>Flight Number</th>
                            <th>Source</th>
                            <th>Destination</th>
                            <th>Departure</th>
                            <th>Arrival</th>
                            <th>Capacity</th>
                            <th>Price</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Flight flight : flights) { %>
                            <tr>
                                <td><%= flight.getFlightId() %></td>
                                <td><%= flight.getFlightNumber() %></td>
                                <td><%= flight.getSource() %></td>
                                <td><%= flight.getDestination() %></td>
                                <td><%= flight.getDepartureTime() %></td>
                                <td><%= flight.getArrivalTime() %></td>
                                <td><%= flight.getCapacity() %></td>
                                <td>₹<%= flight.getPricePerSeat() %></td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
        <% } else { %>
                <div style="background: white; padding: 40px; text-align: center; border-radius: 10px;">
                    <p>No flights available. Add your first flight!</p>
                </div>
        <% } %>
    </div>
    
</body>
</html>