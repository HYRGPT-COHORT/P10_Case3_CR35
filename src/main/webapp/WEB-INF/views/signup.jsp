<%@ page contentType="text/html;charset=UTF-8" language="java"
	isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html>
<head>
<title>Sign Up - Flight Booking System</title>
<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
  font-family: Arial, sans-serif;
  background: linear-gradient(135deg, #cfe9ff 0%, #7dbdff 100%);
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  padding: 20px;
}

.home-link {
	position: absolute;
	top: 20px;
	left: 20px;
	color: white;
	text-decoration: none;
	font-size: 24px;
	font-weight: bold;
}

.home-link:hover {
	opacity: 0.8;
}

.content {
	flex: 1;
	display: flex;
	align-items: center;
	justify-content: center;
}

.container {
	background: white;
	padding: 40px;
	border-radius: 10px;
	box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
	width: 100%;
	max-width: 400px;
}

h2 {
	color: #333;
	margin-bottom: 30px;
	text-align: center;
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

input[type="email"], input[type="password"], input[type="text"], select
	{
	width: 100%;
	padding: 12px;
	border: 1px solid #ddd;
	border-radius: 5px;
	font-size: 14px;
}

input:focus, select:focus {
  outline: none;
  border-color: #7CC7FF;
}

button {
  width: 100%;
  padding: 12px;
  background: #7CC7FF;
  color: white;
  border: none;
  border-radius: 5px;
  font-size: 16px;
  cursor: pointer;
  font-weight: bold;
}

button:hover {
  background: #57B7FF;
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

.login-link {
	text-align: center;
	margin-top: 20px;
	color: #555;
}

.login-link a {
  color: #4DB5FF;
  text-decoration: none;
  font-weight: bold;
}

.login-link a:hover {
	text-decoration: underline;
}

.error-message {
	color: #dc3545;
	font-size: 12px;
	display: block;
	margin-top: 5px;
}

.footer {
  background:  #4DB5FF;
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
	<a href="<%=request.getContextPath()%>/" class="home-link">☁️
		Sky High</a>
	<div class="content">
		<div class="container">
			<h2>Sign Up</h2>

			<c:if test="${not empty error}">
				<div class="alert alert-error">${error}</div>
			</c:if>

			<form:form action="${pageContext.request.contextPath}/signup"
				method="post" modelAttribute="signupRequest">
				<div class="form-group">
					<label for="userEmail">Email *</label>
					<form:input path="userEmail" type="email" id="userEmail"
						placeholder="example@email.com" />
					<form:errors path="userEmail" cssClass="error-message" />
				</div>

				<div class="form-group">
					<label for="userPassword">Password *</label>
					<form:input path="userPassword" type="password" id="userPassword"
						placeholder="Minimum 8 characters" />
					<form:errors path="userPassword" cssClass="error-message" />
				</div>

				<div class="form-group">
					<label for="confirmPassword">Confirm Password *</label>
					<form:input path="confirmPassword" type="password"
						id="confirmPassword" placeholder="Re-enter your password" />
					<form:errors path="confirmPassword" cssClass="error-message" />
				</div>

				<div class="form-group">
					<label for="userRole">Role *</label>
					<%
					String redirectAfterLogin = (String) session.getAttribute("redirectAfterLogin");
					boolean isBookingFlow = "book".equals(redirectAfterLogin);
					%>
					<form:select path="userRole" id="userRole">
						<form:option value="">-- Select Role --</form:option>
						<form:option value="USER">User</form:option>
						<%
						if (!isBookingFlow) {
						%>
						<form:option value="ADMIN">Admin</form:option>
						<%
						}
						%>
					</form:select>
					<form:errors path="userRole" cssClass="error-message" />
					<%
					if (isBookingFlow) {
					%>
					<span
						style="font-size: 12px; color: #666; margin-top: 5px; display: block;">Note:
						Only USER role available for booking</span>
					<%
					}
					%>
				</div>

				<button type="submit">Sign Up</button>
			</form:form>

			<div class="login-link">
				Already have an account? <a
					href="<%=request.getContextPath()%>/login">Login</a>
			</div>
		</div>
	</div>
</body>
</html>
