<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>

<html>

<head>

<title>Admin Dashboard - Flight Booking System</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

/* Keep footer at the bottom of the page without changing layout */
html {
	height: 100%;
}

body {
	min-height: 100vh;
	position: relative;
	padding-bottom: 90px;
	/* reserve space for footer so it won't overlap */
	font-family: Arial, sans-serif;
	background: #f5f5f5;
}

.navbar {
	background: #33CCFF;
	color: white;
	padding: 15px 30px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.navbar h1 {
	font-size: 24px;
}

.navbar a {
	color: white;
	text-decoration: none;
	margin-left: 20px;
}

.navbar a:hover {
	text-decoration: underline;
}

.container {
	max-width: 1200px;
	margin: 40px auto;
	padding: 0 20px;
}

.dashboard-cards {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
	gap: 20px;
	margin-top: 30px;
}

.card {
	background: white;
	padding: 30px;
	border-radius: 10px;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
	text-align: center;
}

.card h3 {
	color: #333;
	margin-bottom: 15px;
}

.card a {
	display: inline-block;
	margin-top: 15px;
	padding: 10px 20px;
	background: #33CCFF;
	color: white;
	text-decoration: none;
	border-radius: 5px;
}

.card a:hover {
	background: #00A9E0;
}

.user-info {
	background: white;
	padding: 20px;
	border-radius: 10px;
	margin-bottom: 20px;
}

/* Make footer stick to bottom of the page */
.footer {
	background: #2c3e50;
	color: white;
	text-align: center;
	padding: 20px;
	position: absolute;
	left: 0;
	bottom: 0;
	width: 100%;
	margin-top: 0; /* overrides inline margin-top */
}
</style>

</head>

<body>

	<div class="navbar">

		<a href="<%= request.getContextPath() %>/logout"
			style="color: white; text-decoration: none;">

			<h1>☁️ Sky High - Admin</h1>
		</a>

		<div>

			<span>Welcome, <%= session.getAttribute("userEmail") != null ? session.getAttribute("userEmail") : "Admin" %></span>

			<a href="<%= request.getContextPath() %>/logout">Logout</a>

		</div>

	</div>



	<div class="container">

		<div class="user-info">

			<h2>Admin Dashboard</h2>

			<p>Manage flights and view all bookings</p>

		</div>



		<div class="dashboard-cards">

			<div class="card">

				<h3>➕ Add New Flight</h3>

				<p>Add a new flight to the system</p>

				<a href="<%= request.getContextPath() %>/admin/flights/new">Add
					Flight</a>

			</div>



			<div class="card">

				<h3>✈️ View All Flights</h3>

				<p>View and manage all flights</p>

				<a href="<%= request.getContextPath() %>/admin/flights">View
					Flights</a>

			</div>



			<div class="card">

				<h3>📋 View All Bookings</h3>

				<p>View all customer bookings</p>

				<a href="<%= request.getContextPath() %>/admin/bookings">View
					Bookings</a>

			</div>



			<div class="card">

				<h3>📊 Flight Analytics</h3>

				<p>View upcoming & completed journeys</p>

				<a href="<%= request.getContextPath() %>/admin/analytics">View
					Analytics</a>

			</div>

		</div>

	</div>



</body>

</html>