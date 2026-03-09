<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.deloitte.FlightReservationSystem.model.Flight" %>
<%@ page import="com.deloitte.FlightReservationSystem.model.InitialBookingRequest" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html>
<head>
    <title>Book Flight - Select Date & Passengers</title>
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
        .container { max-width: 700px; margin: 40px auto; padding: 0 20px; }
        .flight-summary { background: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .form-container { background: white; padding: 40px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .form-group { margin-bottom: 25px; }
        label { display: block; margin-bottom: 8px; color: #333; font-weight: bold; font-size: 14px; }
        input, select { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 5px; font-size: 14px; }
        input:focus, select:focus { outline: none; border-color: #62B5E5; box-shadow: 0 0 5px rgba(98,181,229,0.3); }
        .error { color: #dc3545; font-size: 12px; margin-top: 5px; display: block; }
        .input-error { border-color: #dc3545; }
        button { padding: 12px 30px; background: #62B5E5; color: white; border: none; border-radius: 5px; cursor: pointer; font-weight: bold; width: 100%; font-size: 16px; margin-top: 10px; }
        button:hover { background: #00A9E0; }
        .btn-secondary { background: #6c757d; margin-bottom: 10px; }
        .btn-secondary:hover { background: #5a6268; }
        .alert { padding: 15px; margin-bottom: 20px; border-radius: 5px; font-size: 14px; }
        .alert-error { background: #f8d7da; color: #721c24; border-left: 4px solid #dc3545; }
        .step-indicator { background: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; text-align: center; }
        .step { display: inline-block; padding: 10px 20px; background: #62B5E5; color: white; border-radius: 20px; margin: 0 5px; }
        .step.inactive { background: #ccc; }
        .help-text { font-size: 12px; color: #666; margin-top: 5px; }
        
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
            <a href="<%= request.getContextPath() %>/user/flights/search">Back to Search</a>
            <a href="<%= request.getContextPath() %>/logout">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <% 
            Flight flight = (Flight) request.getAttribute("flight");
            String error = (String) request.getAttribute("error");
        %>
        
        <div class="step-indicator">
            <span class="step">1. Select Date & Passengers</span>
            <span class="step inactive">2. Enter Passenger Details</span>
            <span class="step inactive">3. Confirm Booking</span>
        </div>
        
        <div class="flight-summary">
            <h2 style="margin-bottom: 15px; color: #62B5E5;">✈️ Flight Details</h2>
            <% if (flight != null) { %>
                <p style="margin: 8px 0;"><strong>Flight Number:</strong> <%= flight.getFlightNumber() %></p>
                <p style="margin: 8px 0;"><strong>Route:</strong> <%= flight.getSource() %> → <%= flight.getDestination() %></p>
                <p style="margin: 8px 0;"><strong>Departure:</strong> <%= flight.getDepartureTime() %> | <strong>Arrival:</strong> <%= flight.getArrivalTime() %></p>
                <p style="margin: 8px 0;"><strong>Price per Seat:</strong> ₹<%= flight.getPricePerSeat() %></p>
                <p style="margin: 8px 0;"><strong>Total Seats:</strong> <%= flight.getCapacity() %></p>
            <% } %>
        </div>
        
        <% if (error != null && !error.isEmpty()) { %>
            <div class="alert alert-error">
                <strong>⚠️ Error:</strong> <%= error %>
            </div>
        <% } %>
        
        <div class="form-container">
            <h2 style="margin-bottom: 25px; color: #333;">Select Journey Date & Number of Passengers</h2>
            
            <% String validateUrl = request.getContextPath() + "/bookings/validate"; %>
            <form:form action="<%= validateUrl %>" 
                       method="post" 
                       modelAttribute="initialBookingRequest">
                       
                <form:hidden path="flightId"/>
                
                <div class="form-group">
                    <label for="dateJourney">Journey Date *</label>
                    <% String tomorrow = java.time.LocalDate.now().plusDays(1).toString(); %>
                    <form:input path="dateJourney" 
                                type="date" 
                                id="dateJourney"
                                htmlEscape="false"
                                min="<%= tomorrow %>"/>
                    <form:errors path="dateJourney" cssClass="error"/>
                    <span class="help-text">Select a future date for your journey</span>
                </div>
                
                <div class="form-group">
                    <label for="numberOfPassengers">Number of Passengers *</label>
                    <form:select path="numberOfPassengers" 
                                 id="numberOfPassengers">
                        <form:option value="">Select number of passengers</form:option>
                        <form:option value="1">1 Passenger</form:option>
                        <form:option value="2">2 Passengers</form:option>
                        <form:option value="3">3 Passengers</form:option>
                        <form:option value="4">4 Passengers</form:option>
                        <form:option value="5">5 Passengers</form:option>
                    </form:select>
                    <form:errors path="numberOfPassengers" cssClass="error"/>
                    <span class="help-text">Maximum 5 passengers per booking</span>
                </div>
                
                <button type="button" class="btn-secondary" onclick="window.location='<%= request.getContextPath() %>/user/flights/search'">Cancel</button>
                <button type="submit">Continue</button>
            </form:form>
        </div>
    </div>
    
</body>
</html>