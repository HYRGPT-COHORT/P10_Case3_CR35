<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.deloitte.FlightReservationSystem.model.Flight" %>
<!DOCTYPE html>
<html>
<head>
    <title>Flight Results - Sky High</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        html { height: 100%; }
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            background: #f5f5f5; 
            min-height: 100vh;
            position: relative;
            padding-bottom: 90px;
        }
        
        /* Header */
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px 0;
            box-shadow: 0 2px 10px rgba(0,0,0,0.2);
        }
        .header-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .logo {
            display: flex;
            align-items: center;
            font-size: 28px;
            font-weight: bold;
            text-decoration: none;
            color: white;
        }
        .logo-icon {
            font-size: 36px;
            margin-right: 10px;
        }
        .header-nav a {
            color: white;
            text-decoration: none;
            margin-left: 20px;
            padding: 10px 20px;
            border-radius: 5px;
            font-weight: 600;
        }
        .header-nav a:hover {
            background: rgba(255,255,255,0.2);
        }
        
        /* Container */
        .container { max-width: 1200px; margin: 40px auto; padding: 0 20px; }
        
        /* Search Info */
        .search-info {
            background: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .search-info h2 {
            color: #333;
            margin-bottom: 10px;
        }
        
        /* Flight Cards */
        .flight-card {
            background: white;
            padding: 25px;
            margin-bottom: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
            transition: transform 0.3s, box-shadow 0.3s;
        }
        .flight-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 20px rgba(0,0,0,0.15);
        }
        .flight-info h3 {
            color: #333;
            margin-bottom: 10px;
            font-size: 22px;
        }
        .flight-details {
            color: #666;
            margin: 5px 0;
        }
        .flight-details span {
            display: inline-block;
            margin-right: 20px;
        }
        .flight-route {
            font-size: 18px;
            color: #667eea;
            font-weight: 600;
        }
        .flight-price {
            text-align: center;
        }
        .price-amount {
            font-size: 32px;
            color: #667eea;
            font-weight: bold;
        }
        .price-label {
            color: #666;
            margin: 10px 0;
        }
        .book-btn {
            padding: 12px 30px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            text-decoration: none;
            border-radius: 8px;
            display: inline-block;
            font-weight: bold;
            transition: transform 0.3s;
        }
        .book-btn:hover {
            transform: scale(1.05);
        }
        
        /* No Results */
        .no-results {
            background: white;
            padding: 60px;
            text-align: center;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .no-results h3 {
            color: #333;
            margin-bottom: 15px;
        }
        .no-results p {
            color: #666;
            margin-bottom: 20px;
        }
        
        /* Footer */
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
    <!-- Header -->
    <header class="header">
        <div class="header-container">
            <a href="<%= request.getContextPath() %>/" class="logo">
                <span class="logo-icon">☁️</span>
                <span>Sky High</span>
            </a>
            <nav class="header-nav">
                <a href="<%= request.getContextPath() %>/">Home</a>
                <a href="<%= request.getContextPath() %>/login">Login</a>
                <a href="<%= request.getContextPath() %>/signup">Sign Up</a>
            </nav>
        </div>
    </header>
    
    <!-- Main Content -->
    <div class="container">
        <div class="search-info">
            <h2>Available Flights</h2>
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
                            <div class="flight-route">
                                🛫 <%= flight.getSource() %> → 🛬 <%= flight.getDestination() %>
                            </div>
                            <div class="flight-details">
                                <span>⏰ Departure: <%= flight.getDepartureTime() %></span>
                                <span>⏰ Arrival: <%= flight.getArrivalTime() %></span>
                            </div>
                            <div class="flight-details">
                                <span>💺 Seats Available: <%= flight.getCapacity() %></span>
                            </div>
                        </div>
                        <div class="flight-price">
                            <div class="price-amount">₹<%= flight.getPricePerSeat() %></div>
                            <div class="price-label">per seat</div>
                            <a href="<%= request.getContextPath() %>/login?redirect=book&flightId=<%= flight.getFlightId() %>&date=<%= request.getParameter("date") %>" class="book-btn">
                                Book Now
                            </a>
                        </div>
                    </div>
        <% 
                }
            } else {
        %>
                <div class="no-results">
                    <h3>No Flights Found</h3>
                    <p>Sorry, we couldn't find any flights matching your search criteria.</p>
                    <a href="<%= request.getContextPath() %>/" class="btn">Search Again</a>
                </div>
        <% } %>
    </div>
    
</body>
</html>