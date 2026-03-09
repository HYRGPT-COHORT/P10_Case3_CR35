<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Error - Flight Booking System</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f5f5f5; display: flex; align-items: center; justify-content: center; min-height: 100vh; }
        .error-container { background: white; padding: 60px; border-radius: 10px; box-shadow: 0 10px 25px rgba(0,0,0,0.1); max-width: 600px; text-align: center; }
        .error-icon { font-size: 80px; color: #dc3545; margin-bottom: 20px; }
        h1 { color: #333; margin-bottom: 10px; }
        .error-code { color: #999; font-size: 18px; margin-bottom: 20px; }
        .error-message { color: #666; margin-bottom: 30px; line-height: 1.6; }
        .btn { display: inline-block; padding: 12px 30px; background: #667eea; color: white; text-decoration: none; border-radius: 5px; font-weight: bold; }
        .btn:hover { background: #5568d3; }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="error-icon">⚠️</div>
        <% 
            String errorTitle = (String) request.getAttribute("errorTitle");
            Object status = request.getAttribute("status");
            String errorMessage = (String) request.getAttribute("errorMessage");
        %>
        <h1><%= errorTitle != null ? errorTitle : "Error Occurred" %></h1>
        <div class="error-code">Error Code: <%= status != null ? status : "500" %></div>
        <div class="error-message">
            <%= errorMessage != null ? errorMessage : "An unexpected error occurred. Please try again later." %>
        </div>
        <a href="<%= request.getContextPath() %>/" class="btn">☁️ Go to Home</a>
    </div>
    
</body>
</html>