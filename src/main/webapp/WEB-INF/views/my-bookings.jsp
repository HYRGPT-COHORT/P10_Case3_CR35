<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.deloitte.FlightReservationSystem.model.Booking, java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Bookings</title>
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
        .header { background: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; }
        .booking-card { background: white; padding: 25px; margin-bottom: 20px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .booking-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 15px; padding-bottom: 15px; border-bottom: 2px solid #f0f0f0; }
        .booking-id { font-size: 20px; font-weight: bold; color: #33CCFF; }
        .status-badge { padding: 5px 15px; border-radius: 20px; font-weight: bold; }
        .status-booked { background: #d4edda; color: #155724; }
        .status-cancelled { background: #f8d7da; color: #721c24; }
        .booking-details { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px; margin-bottom: 15px; }
        .detail-item { color: #666; }
        .detail-item strong { color: #333; display: block; margin-bottom: 5px; }
        .btn { padding: 8px 16px; border: none; border-radius: 5px; cursor: pointer; text-decoration: none; display: inline-block; font-weight: bold; }
        .btn-cancel { background: #dc3545; color: white; }
        .btn-cancel:hover { background: #c82333; }
        .btn-view { background: #33CCFF; color: white; }
        .btn-view:hover { background: #00A9E0; }
        .alert { padding: 10px; margin-bottom: 20px; border-radius: 5px; }
        .alert-success { background: #d4edda; color: #155724; }
        .alert-error { background: #f8d7da; color: #721c24; }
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
            <a href="<%= request.getContextPath() %>/user/flights/search">Search Flights</a>
            <a href="<%= request.getContextPath() %>/logout">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <div class="header">
            <h2>My Bookings</h2>
        </div>
        
        <% 
            String success = (String) request.getAttribute("success");
            String error = (String) request.getAttribute("error");
            List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
        %>
        
        <% if (success != null && !success.isEmpty()) { %>
            <div class="alert alert-success"><%= success %></div>
        <% } %>
        
        <% if (error != null && !error.isEmpty()) { %>
            <div class="alert alert-error"><%= error %></div>
        <% } %>
        
        <% if (bookings != null && !bookings.isEmpty()) { %>
            <% for (Booking booking : bookings) { %>
                <div class="booking-card">
                    <div class="booking-header">
                        <div class="booking-id">Booking #<%= booking.getBookingId() %></div>
                        <span class="status-badge <%= "booked".equals(booking.getBookingStatus()) ? "status-booked" : "status-cancelled" %>">
                            <%= booking.getBookingStatus() %>
                        </span>
                    </div>
                    
                    <div class="booking-details">
                        <div class="detail-item">
                            <strong>Booking Date</strong>
                            <%= booking.getBookingDate() %>
                        </div>
                        <div class="detail-item">
                            <strong>Journey Date</strong>
                            <%= booking.getDateJourney() %>
                        </div>
                        <div class="detail-item">
                            <strong>Number of Seats</strong>
                            <%= booking.getNoOfSeats() %>
                        </div>
                        <div class="detail-item">
                            <strong>Total Price</strong>
                            ₹<%= booking.getTotalPrice() %>
                        </div>
                    </div>
                    
                    <div style="margin-top: 15px;">
                        <a href="<%= request.getContextPath() %>/bookings/success/<%= booking.getBookingId() %>" class="btn btn-view">View Details</a>
                        <% if ("booked".equals(booking.getBookingStatus())) { %>
                            <form action="<%= request.getContextPath() %>/bookings/cancel/<%= booking.getBookingId() %>" 
                                  method="post" style="display: inline;" 
                                  onsubmit="return confirm('Are you sure you want to cancel this booking?');">
                                <button type="submit" class="btn btn-cancel">Cancel Booking</button>
                            </form>
                        <% } %>
                    </div>
                </div>
            <% } %>
        <% } else { %>
            <div style="background: white; padding: 40px; text-align: center; border-radius: 10px;">
                <h3>No Bookings Yet</h3>
                <p style="margin: 20px 0;">You haven't made any bookings yet.</p>
                <a href="<%= request.getContextPath() %>/user/flights/search" class="btn btn-view">Search Flights</a>
            </div>
        <% } %>
    </div>
    
</body>
</html>