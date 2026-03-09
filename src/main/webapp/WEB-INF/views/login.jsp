<%@ page contentType="text/html;charset=UTF-8" language="java"
	isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
<title>Login - Flight Booking System</title>
<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
  font-family: Arial, sans-serif;
  background: linear-gradient(135deg, #cfe9ff 0%, #33CCFF  100%);
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.home-link {
  position: absolute;
  top: 20px;
  left: 20px;
  color: #ffffff;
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

input[type="email"], input[type="password"], input[type="text"] {
	width: 100%;
	padding: 12px;
	border: 1px solid #ddd;
	border-radius: 5px;
	font-size: 14px;
}

input:focus {
  outline: none;
  border-color: #00A9E0;
}
button {
  width: 100%;
  padding: 12px;
  background: #33CCFF;
  color: white;
  border: none;
  border-radius: 5px;
  font-size: 16px;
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

.alert-success {
	background: #d4edda;
	color: #155724;
	border: 1px solid #c3e6cb;
}

.alert-error {
	background: #f8d7da;
	color: #721c24;
	border: 1px solid #f5c6cb;
}

.signup-link {
	text-align: center;
	margin-top: 20px;
	color: #555;
}

.signup-link a {
  color: #0076A8;
  text-decoration: none;
  font-weight: bold;
}

.signup-link a:hover {
	text-decoration: underline;
}

.error-message {
	color: #dc3545;
	font-size: 12px;
	display: block;
	margin-top: 5px;
}
</style>
</head>

<body>
	<a href="${pageContext.request.contextPath}/" class="home-link">☁️Sky High</a>

	<div class="content">
		<div class="container">
			<h2>Flight Booking System</h2>

			<c:if test="${not empty sessionScope.redirectAfterLogin}">
				<div class="alert alert-success">Please login to continue with
					your booking</div>
			</c:if>

			<c:if test="${not empty success}">
				<div class="alert alert-success">${success}</div>
			</c:if>

			<c:if test="${not empty error}">
				<div class="alert alert-error">${error}</div>
			</c:if>

			<form:form action="${pageContext.request.contextPath}/login"
				method="post" modelAttribute="loginRequest">
				<div class="form-group">
					<label for="userEmail">Email *</label>
					<form:input path="userEmail" type="email" id="userEmail"
						placeholder="Enter your email" />
					<form:errors path="userEmail" cssClass="error-message" />
				</div>

				<div class="form-group">
					<label for="userPassword">Password *</label>
					<form:input path="userPassword" type="password" id="userPassword"
						placeholder="Enter your password" />
					<form:errors path="userPassword" cssClass="error-message" />
				</div>

				<button type="submit">Login</button>
			</form:form>

			<div class="signup-link">
				Don't have an account? <a
					href="${pageContext.request.contextPath}/signup">Sign Up</a>
			</div>
		</div>
	</div>

</body>
</html>
