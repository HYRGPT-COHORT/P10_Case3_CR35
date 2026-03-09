<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Flight Booking System - Book Your Flight Today</title>
    <style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

/* Header Styles */
.header {
	background: linear-gradient(135deg, #62B5E5 0%, #007CB0 100%);
	color: white;
	padding: 20px 0;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
	position: sticky;
	top: 0;
	z-index: 1000;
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
	transition: all 0.3s;
}

.header-nav a:hover {
	background: rgba(255, 255, 255, 0.2);
}

.btn-signup {
  background: #007CB0;
  color: white;
}

.btn-signup:hover {
  background: #0076A8;
}

/* Hero Section */
.hero {
  background: linear-gradient(135deg, rgba(98, 181, 229, 0.92) 0%, rgba(0, 124, 176, 0.92) 100%),
    url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1200 600"><rect fill="%2362B5E5" width="1200" height="600"/><path fill="%23007CB0" opacity="0.25" d="M0,400 Q300,350 600,400 T1200,400 L1200,600 L0,600 Z"/></svg>');
  background-size: cover;
  background-position: center;
  color: white;
  padding: 80px 20px;
  text-align: center;
}
.hero h1 {
	font-size: 48px;
	margin-bottom: 20px;
	text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
}

.hero p {
	font-size: 20px;
	margin-bottom: 40px;
	opacity: 0.95;
}

/* Search Form */
.search-section {
	max-width: 900px;
	margin: -50px auto 0;
	background: white;
	padding: 40px;
	border-radius: 15px;
	box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
	position: relative;
	z-index: 100;
}

.search-title {
	color: #333;
	font-size: 24px;
	margin-bottom: 30px;
	text-align: center;
}

.search-form {
	display: grid;
	grid-template-columns: 1fr 1fr 1fr auto;
	gap: 20px;
	align-items: end;
}

.form-group {
	display: flex;
	flex-direction: column;
}

.form-group label {
	color: #555;
	font-weight: 600;
	margin-bottom: 8px;
	font-size: 14px;
}

.form-group input {
	padding: 14px;
	border: 2px solid #e0e0e0;
	border-radius: 8px;
	font-size: 16px;
	transition: all 0.3s;
}

.form-group input:focus {
  outline: none;
  border-color: #62B5E5;
  box-shadow: 0 0 0 3px rgba(98, 181, 229, 0.18);
}

.search-btn {
  padding: 14px 30px;
  background: linear-gradient(135deg, #62B5E5 0%, #007CB0 100%);
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 16px;
  font-weight: bold;
  cursor: pointer;
  transition: transform 0.3s, box-shadow 0.3s;
}

.search-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 5px 20px rgba(98, 181, 229, 0.45);
}

/* Features Section */
.features {
	max-width: 1200px;
	margin: 80px auto;
	padding: 0 20px;
}

.features h2 {
	text-align: center;
	font-size: 36px;
	color: #333;
	margin-bottom: 50px;
}

.feature-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
	gap: 30px;
}

.feature-card {
	text-align: center;
	padding: 30px;
	background: #f8f9fa;
	border-radius: 10px;
	transition: transform 0.3s, box-shadow 0.3s;
}

.feature-card:hover {
	transform: translateY(-5px);
	box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
}

.feature-icon {
	font-size: 50px;
	margin-bottom: 20px;
}

.feature-card h3 {
	color: #333;
	margin-bottom: 10px;
}

.feature-card p {
	color: #666;
	line-height: 1.6;
}

/* Footer */
.footer {
	background: #2c3e50;
	color: white;
	padding: 50px 20px 20px;
	margin-top: 80px;
}

.footer-content {
	max-width: 1200px;
	margin: 0 auto;
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
	gap: 40px;
	margin-bottom: 30px;
}

.footer-section h3 {
	margin-bottom: 20px;
	font-size: 20px;
}

.footer-section p, .footer-section a {
	color: #bdc3c7;
	text-decoration: none;
	line-height: 2;
	display: block;
}

.footer-section a:hover {
	color: white;
}

.contact-item {
	display: flex;
	align-items: center;
	margin-bottom: 10px;
}

.contact-item span {
	margin-right: 10px;
	font-size: 18px;
}

.footer-bottom {
	text-align: center;
	padding-top: 20px;
	border-top: 1px solid #34495e;
	color: #95a5a6;
}

/* Responsive Design */
@media ( max-width : 768px) {
	.search-form {
		grid-template-columns: 1fr;
	}
	.hero h1 {
		font-size: 32px;
	}
	.logo {
		font-size: 20px;
	}
	.header-nav a {
		margin-left: 10px;
		padding: 8px 15px;
		font-size: 14px;
	}
}

/* Alert Messages */
.alert {
	max-width: 1200px;
	margin: 20px auto;
	padding: 15px 20px;
	border-radius: 8px;
	text-align: center;
	font-weight: 600;
}

.alert-success {
	background: #d4edda;
	color: #155724;
	border: 1px solid #c3e6cb;
}
</style>
</head>
<body>
    <!-- Header -->
    <header class="header">
        <div class="header-container">
            <div class="logo">
                <span class="logo-icon">☁️</span>
                <span>Sky High</span>
            </div>
            <nav class="header-nav">
                <a href="<%= request.getContextPath() %>/">Home</a>
                <a href="<%= request.getContextPath() %>/login">Login</a>
                <a href="<%= request.getContextPath() %>/signup" class="btn-signup">Sign Up</a>
            </nav>
        </div>
    </header>
    
    <!-- Success Message -->
    <% String success = (String) request.getAttribute("success"); %>
    <% if (success != null && !success.isEmpty()) { %>
        <div class="alert alert-success"><%= success %></div>
    <% } %>
    
    <!-- Hero Section -->
    <section class="hero">
        <h1>Fly Safe - Pay Less</h1>
        <p>Book secure, reliable flights at reasonable prices every time.</p>
    </section>
    
    <!-- Flight Search Section -->
    <section class="search-section">
        <h2 class="search-title">🔍 Search Flights</h2>
        <form action="<%= request.getContextPath() %>/search-flights" method="get" class="search-form">
            <div class="form-group">
                <label for="source">From</label>
                <input type="text" id="source" name="source" placeholder="Source" required>
            </div>
            <div class="form-group">
                <label for="destination">To</label>
                <input type="text" id="destination" name="destination" placeholder="Destination" required>
            </div>
              <div class="form-group">
                <label for="date">Journey Date</label>
                <input type="date" id="date" name="date" required min="<%= java.time.LocalDate.now() %>">
            </div>
            <div class="form-group">
                <button type="submit" class="search-btn">Search</button>
            </div>
        </form>
    </section>
    
    <!-- Features Section -->
    <section class="features">
        <h2>Why Choose Sky High?</h2>
        <div class="feature-grid">
            <div class="feature-card">
                <div class="feature-icon">💰</div>
                <h3>Best Prices</h3>
                <p>Get the most reasonable prices on flights with our world wide connectivity Networks</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">🔒</div>
                <h3>Secure Payments</h3>
                <p>Your information will be proctected with our high security standrads</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">📱</div>
                <h3>24/7 Support</h3>
                <p>Our customer service team is always ready to help you with any questions</p>
            </div>
        </div>
    </section>
    
    <!-- Footer -->
    <footer class="footer">
        <div class="footer-content">
            <div class="footer-section">
                <h3>About Sky High</h3>
                <p>we make our customers to Fly Safe and Securely with reasonble prices</p>
            </div>
          <!--  <div class="footer-section">
                <h3>Quick Links</h3>
                <a href="<%= request.getContextPath() %>/">Home</a>
                <a href="<%= request.getContextPath() %>/login">Login</a>
                <a href="<%= request.getContextPath() %>/signup">Sign Up</a>
            </div>--> 
            <div class="footer-section">
                <h3>Contact Us</h3>
                <div class="contact-item">
                    <span>📧</span>
                    <p>brohithkumar@gmail.com</p>
                </div>
                <div class="contact-item">
                    <span>📞</span>
                    <p>+91 9100760231</p>
                </div>
                <div class="contact-item">
                    <span>📍</span>
                    <p>India</p>
                </div>
            </div>
            <div class="footer-section">
                <h3>Business Hours</h3>
                <p>Avaliable 24/7<p>
            </div>
        </div>
    </footer>
</body>
</html>