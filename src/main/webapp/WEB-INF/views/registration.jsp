<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>ResolveX - Citizen Registration</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: #f3f6fb;
	font-family: Arial, sans-serif;
}

.register-card {
	max-width: 480px;
	margin: 40px auto;
	padding: 35px;
	background: white;
	border-radius: 15px;
	box-shadow: 0 5px 25px rgba(0, 0, 0, 0.08);
}

.brand {
	color: #17365d;
	font-weight: bold;
}

.error {
	color: #dc3545;
	font-size: 13px;
}
</style>

</head>

<body>

	<div class="container">

		<div class="register-card">

			<h2 class="text-center brand">ResolveX</h2>

			<p class="text-center text-muted">Join us to make your community
				better.</p>

			<c:if test="${not empty registrationError}">
				<div class="alert alert-danger">
					<c:out value="${registrationError}" />
				</div>
			</c:if>

			<form:form modelAttribute="registrationDTO" method="post"
				action="${pageContext.request.contextPath}/register">

				<div class="mb-3">

					<label>Full Name</label>

					<form:input path="fullName" cssClass="form-control"
						placeholder="Enter your full name" />

					<form:errors path="fullName" cssClass="error" />

				</div>

				<div class="mb-3">

					<label>Email Address</label>

					<form:input path="email" type="email" cssClass="form-control"
						placeholder="Enter your email" />

					<form:errors path="email" cssClass="error" />

				</div>

				<div class="mb-3">

					<label>Mobile Number</label>

					<form:input path="phone" cssClass="form-control"
						placeholder="Enter mobile number" />

					<form:errors path="phone" cssClass="error" />

				</div>

				<div class="mb-3">

					<label>Password</label>

					<form:password path="password" cssClass="form-control"
						placeholder="Create password" />

					<form:errors path="password" cssClass="error" />

				</div>

				<div class="mb-3">

					<label>Confirm Password</label>

					<form:password path="confirmPassword" cssClass="form-control"
						placeholder="Confirm password" />

					<form:errors path="confirmPassword" cssClass="error" />

				</div>

				<div class="form-check mb-3">

					<form:checkbox path="anonymousDisplay" cssClass="form-check-input" />

					<label class="form-check-label"> Display my complaints
						anonymously to the public </label>

				</div>

				<button type="submit" class="btn btn-primary w-100">Create
					Account</button>

			</form:form>

			<div class="text-center mt-3">

				Already registered? <a
					href="${pageContext.request.contextPath}/login"> Login here </a>

			</div>

		</div>
	</div>

</body>
</html>