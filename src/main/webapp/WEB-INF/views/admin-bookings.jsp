<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.deloitte.FlightReservationSystem.model.Booking, java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <title>All Bookings - Admin</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f5f5f5; }
        .navbar { background: #33CCFF; color: white; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
        .navbar h1 { font-size: 24px; }
        .navbar a { color: white; text-decoration: none; margin-left: 20px; }
        .container { max-width: 1200px; margin: 40px auto; padding: 0 20px; }
        .header { background: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; }
        table { width: 100%; background: white; border-radius: 10px; overflow: hidden; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        th, td { padding: 15px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #33CCFF; color: white; }
        tr:hover { background: #f5f5f5; }
        .status-booked { color: green; font-weight: bold; }
        .status-cancelled { color: red; font-weight: bold; }
        .footer {
            background: #2c3e50;
            color: white;
            text-align: center;
            padding: 20px;
            position: absolute;
            left: 0;
            bottom: 0;
            width: 100%;
            margin-top: 0 !important; /* overrides inline margin-top */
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
            <h2>All Bookings</h2>
        </div>
        
        <% 
            List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
            if (bookings != null && !bookings.isEmpty()) {
        %>
                <table>
                    <thead>
                        <tr>
                            <th>Booking ID</th>
                            <th>User ID</th>
                            <th>Flight ID</th>
                            <th>Booking Date</th>
                            <th>Journey Date</th>
                            <th>Seats</th>
                            <th>Total Price</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Booking booking : bookings) { %>
                            <tr>
                                <td><%= booking.getBookingId() %></td>
                                <td><%= booking.getUserId() %></td>
                                <td><%= booking.getFlightId() %></td>
                                <td><%= booking.getBookingDate() %></td>
                                <td><%= booking.getDateJourney() %></td>
                                <td><%= booking.getNoOfSeats() %></td>
                                <td>₹<%= booking.getTotalPrice() %></td>
                                <td class="<%= "booked".equals(booking.getBookingStatus()) ? "status-booked" : "status-cancelled" %>">
                                    <%= booking.getBookingStatus() %>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
        <% } else { %>
                <div style="background: white; padding: 40px; text-align: center; border-radius: 10px;">
                    <p>No bookings yet.</p>
                </div>
        <% } %>
    </div>
    
</body>
</html>