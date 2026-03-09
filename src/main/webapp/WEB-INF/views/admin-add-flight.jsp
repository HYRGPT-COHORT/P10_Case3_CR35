<%@ page contentType="text/html;charset=UTF-8" language="java"
	isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html>
<head>
<title>Add Flight - Admin</title>
<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

html {
	height: 100%;
}

body {
	font-family: Arial, sans-serif;
	background: #f5f5f5;
	min-height: 100vh;
	position: relative;
	padding-bottom: 90px;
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

.container {
	max-width: 800px;
	margin: 40px auto;
	padding: 0 20px;
}

.form-container {
	background: white;
	padding: 40px;
	border-radius: 10px;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.form-group {
	margin-bottom: 20px;
}

label {
	display: block;
	margin-bottom: 5px;
	color: #555;
	font-weight: bold;
}

input[type="text"], input[type="number"] {
	width: 100%;
	padding: 12px;
	border: 1px solid #ddd;
	border-radius: 5px;
}

input:focus {
	outline: none;
	border-color: #33CCFF;
}

.form-row {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 20px;
}

button {
	padding: 12px 30px;
	background: #33CCFF;
	color: white;
	border: none;
	border-radius: 5px;
	cursor: pointer;
	font-weight: bold;
}

button:hover {
	background: #00A9E0;
}

.alert {
	padding: 10px;
	margin-bottom: 20px;
	border-radius: 5px;
}

.alert-error {
	background: #f8d7da;
	color: #721c24;
	border: 1px solid #f5c6cb;
}

.error-message {
	color: #dc3545;
	font-size: 12px;
	display: block;
	margin-top: 5px;
}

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
<div class="navbar">
  <h1>
    <a href="<%=request.getContextPath()%>/logout"
       style="color: white; text-decoration: none;">
      ☁️ Sky High - Admin
    </a>
  </h1>

  <div>
    <a href="<%=request.getContextPath()%>/admin/dashboard">Dashboard</a>
    <a href="<%=request.getContextPath()%>/admin/flights">Back to Flights</a>
    <a href="<%=request.getContextPath()%>/logout">Logout</a>
  </div>
</div>
	<div class="container">
		<div class="form-container">
			<h2>Add New Flight</h2>

			<c:if test="${not empty error}">
				<div class="alert alert-error">${error}</div>
			</c:if>

			<form:form action="${pageContext.request.contextPath}/admin/flights"
				method="post" modelAttribute="flightRequest">
				<div class="form-group">
					<label for="flightNumber">Flight Number *</label>
					<form:input path="flightNumber" type="text" id="flightNumber"
						placeholder="e.g., AI101" />
					<form:errors path="flightNumber" cssClass="error-message" />
				</div>

				<div class="form-row">
					<div class="form-group">
						<label for="source">Source *</label>
						<form:input path="source" type="text" id="source"
							placeholder="e.g., Delhi" />
						<form:errors path="source" cssClass="error-message" />
					</div>

					<div class="form-group">
						<label for="destination">Destination *</label>
						<form:input path="destination" type="text" id="destination"
							placeholder="e.g., Mumbai" />
						<form:errors path="destination" cssClass="error-message" />
					</div>
				</div>

				<div class="form-row">
					<div class="form-group">
						<label for="departureTime">Departure Time *</label>
						<form:input path="departureTime" type="text" id="departureTime"
							placeholder="e.g., 10:00 AM" />
						<form:errors path="departureTime" cssClass="error-message" />
					</div>

					<div class="form-group">
						<label for="arrivalTime">Arrival Time *</label>
						<form:input path="arrivalTime" type="text" id="arrivalTime"
							placeholder="e.g., 12:30 PM" />
						<form:errors path="arrivalTime" cssClass="error-message" />
					</div>
				</div>

				<div class="form-row">
					<div class="form-group">
						<label for="capacity">Capacity (default: 20)</label>
						<form:input path="capacity" type="number" id="capacity" min="1" />
						<form:errors path="capacity" cssClass="error-message" />
					</div>

					<div class="form-group">
						<label for="pricePerSeat">Price Per Seat *</label>
						<form:input path="pricePerSeat" type="number" id="pricePerSeat"
							step="0.01" min="0.01" placeholder="e.g., 5000" />
						<form:errors path="pricePerSeat" cssClass="error-message" />
					</div>
				</div>

				<button type="submit">Add Flight</button>
			</form:form>
		</div>
	</div>
</body>
</html>