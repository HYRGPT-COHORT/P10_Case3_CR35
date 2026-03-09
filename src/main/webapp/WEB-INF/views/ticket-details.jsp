<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Ticket Details</title>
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
        .navbar { background: #667eea; color: white; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
        .navbar h1 { font-size: 24px; }
        .navbar a { color: white; text-decoration: none; margin-left: 20px; }
        .container { max-width: 800px; margin: 40px auto; padding: 0 20px; }
        .ticket-card { background: white; padding: 40px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); border-left: 5px solid #667eea; }
        .ticket-header { text-align: center; margin-bottom: 30px; padding-bottom: 20px; border-bottom: 2px dashed #ddd; }
        .pnr { font-size: 32px; font-weight: bold; color: #667eea; }
        .status { padding: 5px 15px; border-radius: 20px; font-weight: bold; display: inline-block; margin-top: 10px; }
        .status-booked { background: #d4edda; color: #155724; }
        .status-cancelled { background: #f8d7da; color: #721c24; }
        .detail-section { margin-bottom: 30px; }
        .detail-section h3 { color: #333; margin-bottom: 15px; }
        .detail-row { display: flex; justify-content: space-between; padding: 12px 0; border-bottom: 1px solid #f0f0f0; }
        .detail-row strong { color: #555; }
        .detail-row span { color: #333; font-weight: 500; }
        .btn { padding: 12px 24px; background: #667eea; color: white; text-decoration: none; border-radius: 5px; display: inline-block; margin-right: 10px; }
        .btn:hover { background: #5568d3; }
        .btn-cancel { background: #dc3545; border: none; cursor: pointer; font-weight: bold; }
        .btn-cancel:hover { background: #c82333; }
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
        <div class="ticket-card">
            <div class="ticket-header">
                <div style="color: #666; margin-bottom: 10px;">PNR NUMBER</div>
                <div class="pnr">${ticket.pnrNo}</div>
                <span class="status ${ticket.ticketStatus == 'booked' ? 'status-booked' : 'status-cancelled'}">
                    ${ticket.ticketStatus}
                </span>
            </div>
            
            <div class="detail-section">
                <h3>Passenger Details</h3>
                <div class="detail-row">
                    <strong>Name</strong>
                    <span>${ticket.passengerName}</span>
                </div>
                <div class="detail-row">
                    <strong>Gender</strong>
                    <span>${ticket.gender}</span>
                </div>
                <div class="detail-row">
                    <strong>Age</strong>
                    <span>${ticket.age}</span>
                </div>
                <div class="detail-row">
                    <strong>Seat Number</strong>
                    <span>${ticket.seatNo}</span>
                </div>
            </div>
            
            <div class="detail-section">
                <h3>Flight Details</h3>
                <div class="detail-row">
                    <strong>Flight Number</strong>
                    <span>${flight.flightNumber}</span>
                </div>
                <div class="detail-row">
                    <strong>From</strong>
                    <span>${flight.source}</span>
                </div>
                <div class="detail-row">
                    <strong>To</strong>
                    <span>${flight.destination}</span>
                </div>
                <div class="detail-row">
                    <strong>Departure</strong>
                    <span>${flight.departureTime}</span>
                </div>
                <div class="detail-row">
                    <strong>Arrival</strong>
                    <span>${flight.arrivalTime}</span>
                </div>
                <div class="detail-row">
                    <strong>Journey Date</strong>
                    <span>${ticket.dateOfJourney}</span>
                </div>
            </div>
            
            <div class="detail-section">
                <h3>Booking Information</h3>
                <div class="detail-row">
                    <strong>Booking ID</strong>
                    <span>${booking.bookingId}</span>
                </div>
                <div class="detail-row">
                    <strong>Booking Date</strong>
                    <span>${booking.bookingDate}</span>
                </div>
            </div>
            
            <div style="text-align: center; margin-top: 30px;">
                <a href="<%= request.getContextPath() %>/bookings/my-bookings" class="btn">Back to My Bookings</a>
                <c:if test="${ticket.ticketStatus == 'booked'}">
                    <form action="<%= request.getContextPath() %>/bookings/cancel-ticket/${ticket.pnrNo}" 
                          method="post" style="display: inline;" 
                          onsubmit="return confirm('Are you sure you want to cancel this ticket?');">
                        <button type="submit" class="btn btn-cancel">Cancel Ticket</button>
                    </form>
                </c:if>
            </div>
        </div>
    </div>
</body>
</html>