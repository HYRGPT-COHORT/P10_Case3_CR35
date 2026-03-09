<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.deloitte.FlightReservationSystem.model.Flight, com.deloitte.FlightReservationSystem.model.Booking, java.util.Map, java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <title>Flight Analytics - Admin</title>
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
        .container { max-width: 1400px; margin: 40px auto; padding: 0 20px; }
        .header { background: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; }
        
        /* Tab Styles */
        .tabs { background: white; border-radius: 10px; overflow: hidden; margin-bottom: 20px; }
        .tab-buttons { display: flex; background: #f8f9fa; border-bottom: 2px solid #ddd; }
        .tab-button { flex: 1; padding: 15px; background: none; border: none; cursor: pointer; font-size: 16px; font-weight: bold; transition: all 0.3s; }
        .tab-button:hover { background: #e9ecef; }
        .tab-button.active { background: #33CCFF; color: white; border-bottom: 3px solid #5568d3; }
        .tab-content { display: none; padding: 20px; }
        .tab-content.active { display: block; }
        
        /* Flight Card Styles */
        .flight-card { background: white; padding: 25px; margin-bottom: 20px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .flight-header { display: flex; justify-content: space-between; align-items: center; padding-bottom: 15px; border-bottom: 2px solid #33CCFF; margin-bottom: 15px; }
        .flight-number { font-size: 22px; font-weight: bold; color: #33CCFF; }
        .flight-route { font-size: 18px; color: #555; }
        .flight-info { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px; margin-bottom: 20px; }
        .info-item { color: #666; }
        .info-item strong { color: #333; display: block; margin-bottom: 5px; }
        
        /* Booking Table */
        .bookings-section { margin-top: 20px; }
        .bookings-section h4 { color: #333; margin-bottom: 10px; padding: 10px; background: #f8f9fa; border-radius: 5px; }
        table { width: 100%; background: white; border-radius: 5px; overflow: hidden; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #f8f9fa; font-weight: 600; color: #555; }
        tr:hover { background: #f5f5f5; }
        
        .no-data { text-align: center; padding: 60px 20px; color: #999; }
        .no-data-icon { font-size: 60px; margin-bottom: 15px; }
        
        .badge { padding: 5px 12px; border-radius: 12px; font-size: 12px; font-weight: bold; }
        .badge-upcoming { background: #d1ecf1; color: #0c5460; }
        .badge-completed { background: #d4edda; color: #155724; }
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
    <script>
        function showTab(tabName) {
            // Hide all tabs
            var tabs = document.getElementsByClassName('tab-content');
            for (var i = 0; i < tabs.length; i++) {
                tabs[i].classList.remove('active');
            }
            
            // Remove active class from all buttons
            var buttons = document.getElementsByClassName('tab-button');
            for (var i = 0; i < buttons.length; i++) {
                buttons[i].classList.remove('active');
            }
            
            // Show selected tab
            document.getElementById(tabName + '-tab').classList.add('active');
            document.getElementById(tabName + '-button').classList.add('active');
        }
    </script>
</head>
<body>
    <div class="navbar">
        <a href="<%= request.getContextPath() %>/logout" style="color: white; text-decoration: none;">
            <h1>☁️ Sky High - Admin</h1>
        </a>
        <div>
            <a href="<%= request.getContextPath() %>/admin/dashboard">Dashboard</a>
            <a href="<%= request.getContextPath() %>/admin/flights">All Flights</a>
            <a href="<%= request.getContextPath() %>/logout">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <div class="header">
            <h2>✈️ Flight Analytics - Journey Status</h2>
            <p style="color: #666; margin-top: 10px;">View upcoming and completed flight journeys with booking details</p>
        </div>
        
        <% 
            Map<String, Map<Flight, List<Booking>>> analytics = 
                (Map<String, Map<Flight, List<Booking>>>) request.getAttribute("analytics");
            Map<Flight, List<Booking>> upcomingFlights = analytics.get("upcoming");
            Map<Flight, List<Booking>> completedFlights = analytics.get("completed");
        %>
        
        <div class="tabs">
            <div class="tab-buttons">
                <button class="tab-button active" id="upcoming-button" onclick="showTab('upcoming')">
                    📅 Upcoming Journeys (<%= upcomingFlights.size() %>)
                </button>
                <button class="tab-button" id="completed-button" onclick="showTab('completed')">
                    ✅ Completed Journeys (<%= completedFlights.size() %>)
                </button>
            </div>
            
            <!-- Upcoming Journeys Tab -->
            <div id="upcoming-tab" class="tab-content active">
                <% if (upcomingFlights.isEmpty()) { %>
                    <div class="no-data">
                        <div class="no-data-icon">📭</div>
                        <h3>No Upcoming Journeys</h3>
                        <p>There are no upcoming flights with bookings at the moment.</p>
                    </div>
                <% } else { %>
                    <% for (Map.Entry<Flight, List<Booking>> entry : upcomingFlights.entrySet()) { 
                        Flight flight = entry.getKey();
                        List<Booking> bookings = entry.getValue();
                        int totalPassengers = bookings.stream().mapToInt(Booking::getNoOfSeats).sum();
                        double totalRevenue = bookings.stream().mapToDouble(Booking::getTotalPrice).sum();
                    %>
                        <div class="flight-card">
                            <div class="flight-header">
                                <div>
                                    <div class="flight-number"><%= flight.getFlightNumber() %></div>
                                    <div class="flight-route">
                                        🛫 <%= flight.getSource() %> → 🛬 <%= flight.getDestination() %>
                                    </div>
                                </div>
                                <span class="badge badge-upcoming">UPCOMING</span>
                            </div>
                            
                            <div class="flight-info">
                                <div class="info-item">
                                    <strong>Departure Time</strong>
                                    <%= flight.getDepartureTime() %>
                                </div>
                                <div class="info-item">
                                    <strong>Arrival Time</strong>
                                    <%= flight.getArrivalTime() %>
                                </div>
                                <div class="info-item">
                                    <strong>Total Bookings</strong>
                                    <%= bookings.size() %>
                                </div>
                                <div class="info-item">
                                    <strong>Total Passengers</strong>
                                    <%= totalPassengers %> / <%= flight.getCapacity() %>
                                </div>
                                <div class="info-item">
                                    <strong>Price per Seat</strong>
                                    ₹<%= flight.getPricePerSeat() %>
                                </div>
                                <div class="info-item">
                                    <strong>Total Revenue</strong>
                                    ₹<%= String.format("%.2f", totalRevenue) %>
                                </div>
                            </div>
                            
                            <div class="bookings-section">
                                <h4>📋 Booking Details (<%= bookings.size() %> bookings)</h4>
                                <table>
                                    <thead>
                                        <tr>
                                            <th>Booking ID</th>
                                            <th>User ID</th>
                                            <th>Journey Date</th>
                                            <th>Passengers</th>
                                            <th>Booking Date</th>
                                            <th>Amount</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% for (Booking booking : bookings) { %>
                                            <tr>
                                                <td>#<%= booking.getBookingId() %></td>
                                                <td><%= booking.getUserId() %></td>
                                                <td><%= booking.getDateJourney() %></td>
                                                <td><%= booking.getNoOfSeats() %></td>
                                                <td><%= booking.getBookingDate() %></td>
                                                <td>₹<%= booking.getTotalPrice() %></td>
                                            </tr>
                                        <% } %>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    <% } %>
                <% } %>
            </div>
            
            <!-- Completed Journeys Tab -->
            <div id="completed-tab" class="tab-content">
                <% if (completedFlights.isEmpty()) { %>
                    <div class="no-data">
                        <div class="no-data-icon">📭</div>
                        <h3>No Completed Journeys</h3>
                        <p>There are no completed flights with bookings yet.</p>
                    </div>
                <% } else { %>
                    <% for (Map.Entry<Flight, List<Booking>> entry : completedFlights.entrySet()) { 
                        Flight flight = entry.getKey();
                        List<Booking> bookings = entry.getValue();
                        int totalPassengers = bookings.stream().mapToInt(Booking::getNoOfSeats).sum();
                        double totalRevenue = bookings.stream().mapToDouble(Booking::getTotalPrice).sum();
                    %>
                        <div class="flight-card">
                            <div class="flight-header">
                                <div>
                                    <div class="flight-number"><%= flight.getFlightNumber() %></div>
                                    <div class="flight-route">
                                        🛫 <%= flight.getSource() %> → 🛬 <%= flight.getDestination() %>
                                    </div>
                                </div>
                                <span class="badge badge-completed">COMPLETED</span>
                            </div>
                            
                            <div class="flight-info">
                                <div class="info-item">
                                    <strong>Departure Time</strong>
                                    <%= flight.getDepartureTime() %>
                                </div>
                                <div class="info-item">
                                    <strong>Arrival Time</strong>
                                    <%= flight.getArrivalTime() %>
                                </div>
                                <div class="info-item">
                                    <strong>Total Bookings</strong>
                                    <%= bookings.size() %>
                                </div>
                                <div class="info-item">
                                    <strong>Total Passengers</strong>
                                    <%= totalPassengers %> / <%= flight.getCapacity() %>
                                </div>
                                <div class="info-item">
                                    <strong>Price per Seat</strong>
                                    ₹<%= flight.getPricePerSeat() %>
                                </div>
                                <div class="info-item">
                                    <strong>Total Revenue</strong>
                                    ₹<%= String.format("%.2f", totalRevenue) %>
                                </div>
                            </div>
                            
                            <div class="bookings-section">
                                <h4>📋 Booking Details (<%= bookings.size() %> bookings)</h4>
                                <table>
                                    <thead>
                                        <tr>
                                            <th>Booking ID</th>
                                            <th>User ID</th>
                                            <th>Journey Date</th>
                                            <th>Passengers</th>
                                            <th>Booking Date</th>
                                            <th>Amount</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% for (Booking booking : bookings) { %>
                                            <tr>
                                                <td>#<%= booking.getBookingId() %></td>
                                                <td><%= booking.getUserId() %></td>
                                                <td><%= booking.getDateJourney() %></td>
                                                <td><%= booking.getNoOfSeats() %></td>
                                                <td><%= booking.getBookingDate() %></td>
                                                <td>₹<%= booking.getTotalPrice() %></td>
                                            </tr>
                                        <% } %>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    <% } %>
                <% } %>
            </div>
        </div>
    </div>
</body>
</html>