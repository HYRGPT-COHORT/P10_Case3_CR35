<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.deloitte.FlightReservationSystem.model.Flight" %>
<%@ page import="com.deloitte.FlightReservationSystem.model.InitialBookingRequest" %>
<% 
    Flight flight = (Flight) request.getAttribute("flight");
    InitialBookingRequest initialRequest = (InitialBookingRequest) request.getAttribute("initialRequest");
    String error = (String) request.getAttribute("error");
    
    // Variables for JavaScript
    int numberOfPassengers = (initialRequest != null) ? initialRequest.getNumberOfPassengers() : 1;
    double flightPrice = (flight != null) ? flight.getPricePerSeat() : 0.0;
    Long flightId = (flight != null) ? flight.getFlightId() : null;
%>
<!DOCTYPE html>
<html>
<head>
    <title>Enter Passenger Details</title>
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
        .flight-summary { background: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .form-container { background: white; padding: 40px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 5px; color: #333; font-weight: bold; }
        input, select { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 5px; }
        input:focus, select:focus { outline: none; border-color: #33CCFF; box-shadow: 0 0 5px rgba(51,204,255,0.3); }
        .passenger-section { border: 2px solid #33CCFF ; padding: 20px; margin-bottom: 20px; border-radius: 10px; background: #f8f9ff; }
        .passenger-section h3 { margin-bottom: 15px; color: #33CCFF ; }
        .form-row { display: grid; grid-template-columns: 2fr 1fr 1fr; gap: 15px; }
        button { padding: 12px 30px; background: #33CCFF ; color: white; border: none; border-radius: 5px; cursor: pointer; font-weight: bold; }
        button:hover { background: #00A9E0 ; }
        .btn-secondary { background: #6c757d; margin-right: 10px; }
        .btn-secondary:hover { background: #5a6268; }
        .alert { padding: 15px; margin-bottom: 20px; border-radius: 5px; }
        .alert-error { background: #f8d7da; color: #721c24; border-left: 4px solid #dc3545; }
        .alert-success { background: #d4edda; color: #155724; border-left: 4px solid #28a745; }
        .step-indicator { background: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; text-align: center; }
        .step { display: inline-block; padding: 10px 20px; background: #33CCFF ; color: white; border-radius: 20px; margin: 0 5px; }
        .step.inactive { background: #ccc; }
        .step.completed { background: #28a745; }
        .booking-info { background: #e7f3ff; padding: 15px; border-radius: 5px; margin-bottom: 20px; border-left: 4px solid #33CCFF ; }
        .delete-btn { background: #dc3545; color: white; border: none; padding: 8px 15px; border-radius: 5px; cursor: pointer; font-size: 14px; margin-left: auto; }
        .delete-btn:hover { background: #c82333; }
        .passenger-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 15px; }
        .passenger-header h3 { margin: 0; color: #33CCFF ; }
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
    <!-- Hidden data for JavaScript -->
    <div id="bookingData" data-passenger-count="<%=numberOfPassengers%>" data-price="<%=flightPrice%>" style="display:none;"></div>
    
    <script type="text/javascript">
        // Initialize passenger count and price from data attributes
        var bookingData = document.getElementById('bookingData');
        var passengerCount = parseInt(bookingData.getAttribute('data-passenger-count'));
        var pricePerSeat = parseFloat(bookingData.getAttribute('data-price'));
        
        function deletePassenger(button) {
            if (passengerCount <= 1) {
                alert('At least one passenger is required');
                return;
            }
            
            const section = button.closest('.passenger-section');
            section.remove();
            passengerCount--;
            
            // Renumber remaining passengers
            const sections = document.querySelectorAll('.passenger-section');
            sections.forEach((section, index) => {
                const header = section.querySelector('.passenger-header h3');
                header.textContent = '✈️ Passenger ' + (index + 1);
            });
            
            // Update passenger count and total amount display
            updateBookingInfo();
        }
        
        function updateBookingInfo() {
            const passengerCountEl = document.getElementById('passengerCount');
            const totalAmountEl = document.getElementById('totalAmount');
            
            if (passengerCountEl) {
                passengerCountEl.textContent = passengerCount;
            }
            if (totalAmountEl) {
                totalAmountEl.textContent = '₹' + (pricePerSeat * passengerCount);
            }
        }
        
        function validateForm() {
            const form = document.getElementById('passengerForm');
            const names = form.querySelectorAll('input[name="passengerNames"]');
            const genders = form.querySelectorAll('select[name="genders"]');
            const ages = form.querySelectorAll('input[name="ages"]');
            
            if (names.length === 0) {
                alert('At least one passenger is required');
                return false;
            }
            
            for (let i = 0; i < names.length; i++) {
                if (!names[i].value.trim()) {
                    alert('Please enter name for Passenger ' + (i + 1));
                    names[i].focus();
                    return false;
                }
                if (!genders[i].value) {
                    alert('Please select gender for Passenger ' + (i + 1));
                    genders[i].focus();
                    return false;
                }
                if (!ages[i].value || ages[i].value < 1 || ages[i].value > 120) {
                    alert('Please enter valid age (1-120) for Passenger ' + (i + 1));
                    ages[i].focus();
                    return false;
                }
            }
            return true;
        }
    </script>
    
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
        
        <div class="step-indicator">
            <span class="step completed">✓ Date & Passengers Selected</span>
            <span class="step">2. Enter Passenger Details</span>
            <span class="step inactive">3. Confirm Booking</span>
        </div>
        
        <div class="flight-summary">
           <h2 style="margin-bottom: 15px; color: #33CCFF;">✈️ Flight Details</h2>
            <% if (flight != null) { %>
                <p style="margin: 8px 0;"><strong>Flight Number:</strong> <%= flight.getFlightNumber() %></p>
                <p style="margin: 8px 0;"><strong>Route:</strong> <%= flight.getSource() %> → <%= flight.getDestination() %></p>
                <p style="margin: 8px 0;"><strong>Departure:</strong> <%= flight.getDepartureTime() %> | <strong>Arrival:</strong> <%= flight.getArrivalTime() %></p>
                <p style="margin: 8px 0;"><strong>Price per Seat:</strong> ₹<%= flight.getPricePerSeat() %></p>
            <% } %>
        </div>
        
        <% if (initialRequest != null) { %>
        <div class="booking-info">
            <h3 style="margin-bottom: 10px; color: #333;">📅 Booking Information</h3>
            <p style="margin: 5px 0;"><strong>Journey Date:</strong> <%= initialRequest.getDateJourney() %></p>
            <p style="margin: 5px 0;"><strong>Number of Passengers:</strong> <span id="passengerCount"><%= initialRequest.getNumberOfPassengers() %></span></p>
            <p style="margin: 5px 0;"><strong>Total Amount:</strong> <span id="totalAmount">₹<%= flight.getPricePerSeat() * initialRequest.getNumberOfPassengers() %></span></p>
        </div>
        <% } %>
        
        <% if (error != null && !error.isEmpty()) { %>
            <div class="alert alert-error">
                <strong>⚠️ Error:</strong> <%= error %>
            </div>
        <% } %>
        
        <div class="form-container">
            <h2 style="margin-bottom: 25px; color: #333;">Enter Passenger Details</h2>
            <p style="margin-bottom: 20px; color: #666;">Please provide details for all passengers</p>
            
            <form id="passengerForm" action="<%= request.getContextPath() %>/bookings/book" method="post" onsubmit="return validateForm()">
                <input type="hidden" name="flightId" value="<%= flight != null ? flight.getFlightId() : "" %>">
                
                <% 
                if (initialRequest != null) {
                    for (int i = 0; i < numberOfPassengers; i++) {
                %>
                <div class="passenger-section">
                    <div class="passenger-header">
                        <h3>✈️ Passenger <%= i + 1 %></h3>
                        <button type="button" class="delete-btn" onclick="deletePassenger(this)">🗑️ Delete</button>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label>Passenger Name *</label>
                            <input type="text" name="passengerNames" placeholder="Enter full name" required>
                        </div>
                        <div class="form-group">
                            <label>Gender *</label>
                            <select name="genders" required>
                                <option value="">Select</option>
                                <option value="MALE">Male</option>
                                <option value="FEMALE">Female</option>
                                <option value="OTHER">Other</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Age *</label>
                            <input type="number" name="ages" min="1" max="120" placeholder="Age" required>
                        </div>
                    </div>
                </div>
                <% 
                    }
                }
                %>
                
                <div style="margin-top: 30px;">
                    <button type="button" class="btn-secondary" onclick="window.location='<%= request.getContextPath() %>/bookings/book/<%= flightId %>'">← Back</button>
                    <button type="submit">Confirm Booking →</button>
                </div>
            </form>
        </div>
    </div>
    
</body>
</html>