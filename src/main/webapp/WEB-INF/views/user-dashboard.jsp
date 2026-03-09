<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Dashboard - Flight Booking System</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        html { height: 100%; }
        body { 
    font-family: Arial, sans-serif; 
    background: #e6f2ff;
    min-height: 100vh;
    position: relative;
    padding-bottom: 90px;
    }
        .navbar { background: #62B5E5; color: white; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
        .navbar h1 { font-size: 24px; }
        .navbar a { color: white; text-decoration: none; margin-left: 20px; }
        .navbar a:hover { text-decoration: underline; }
        .container { max-width: 1200px; margin: 40px auto; padding: 0 20px; }
        .dashboard-cards { display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px; margin-top: 30px; }
        .card { background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); text-align: center; }
        .card h3 { color: #62B5E5; margin-bottom: 15px; }
        .card a { display: inline-block; margin-top: 15px; padding: 10px 20px; background: #62B5E5; color: white; text-decoration: none; border-radius: 5px; }
        .card a:hover { background: #33CCFF; }
        .user-info { background: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; }
        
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
            <span>Welcome, <%= session.getAttribute("userEmail") != null ? session.getAttribute("userEmail") : "User" %></span>
            <a href="<%= request.getContextPath() %>/logout">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <div class="user-info">
            <h2>User Dashboard</h2>
            <p>Search flights, book tickets, and manage your bookings</p>
        </div>
        
        <div class="dashboard-cards">
            <div class="card">
                <h3>🔍 Search Flights</h3>
                <p>Find flights by source and destination</p>
                <a href="<%= request.getContextPath() %>/user/flights/search">Search Flights</a>
            </div>
            
            <div class="card">
                <h3>📋 My Bookings</h3>
                <p>View and manage your bookings</p>
                <a href="<%= request.getContextPath() %>/bookings/my-bookings">View Bookings</a>
            </div>
        </div>
    </div>
    
</body>
</html>