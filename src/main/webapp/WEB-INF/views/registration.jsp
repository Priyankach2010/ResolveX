<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>ResolveX - Citizen Registration</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
:root {
	--primary: #1B365D;
	--primary-hover: #294B78;
	--background: #F8FAFA;
	--card: #FFFFFF;
	--border: #DCE4ED;
	--text: #26364A;
	--muted: #758397;
}

body {
	background: var(--background);
	font-family: Arial, sans-serif;
	color: var(--text);
	min-height: 100vh;
	padding: 35px 15px;
}

.register-card {
	max-width: 520px;
	margin: 0 auto;
	padding: 35px;
	background: var(--card);
	border: 1px solid var(--border);
	border-radius: 12px;
	box-shadow: 0 5px 20px rgba(27, 54, 93, 0.08);
}

.brand {
	color: var(--primary);
	font-weight: bold;
	letter-spacing: 0.5px;
}

.subtitle {
	color: var(--muted);
	font-size: 14px;
}

.form-label {
	color: var(--text);
	font-weight: 600;
	font-size: 14px;
	margin-bottom: 7px;
}

.form-control {
	border: 1px solid var(--border);
	border-radius: 7px;
	padding: 10px 12px;
	font-size: 14px;
}

.form-control:focus {
	border-color: var(--primary);
	box-shadow: 0 0 0 0.2rem rgba(27, 54, 93, 0.12);
}

.form-check-input:checked {
	background-color: var(--primary);
	border-color: var(--primary);
}

.form-check-input:focus {
	border-color: var(--primary);
	box-shadow: 0 0 0 0.2rem rgba(27, 54, 93, 0.12);
}

.form-check-label {
	color: var(--text);
	font-size: 13px;
}

.btn-primary {
	background: var(--primary);
	border-color: var(--primary);
	border-radius: 7px;
	padding: 11px;
	font-weight: 600;
}

.btn-primary:hover {
	background: var(--primary-hover);
	border-color: var(--primary-hover);
}

.error {
	color: #dc3545;
	font-size: 12px;
	display: block;
	margin-top: 5px;
}

.login-link {
	color: var(--primary);
	font-weight: 600;
	text-decoration: none;
}

.login-link:hover {
	color: var(--primary-hover);
	text-decoration: underline;
}

@media ( max-width : 576px) {
	.register-card {
		padding: 25px 20px;
	}
}
</style>
</head>

<body>

	<div class="container">

		<div class="register-card">

			<div class="text-center mb-4">
				<h2 class="brand">ResolveX</h2>
				<p class="subtitle">Join us to make your community better.</p>
			</div>

			<c:if test="${not empty registrationError}">
				<div class="alert alert-danger" role="alert">
					<c:out value="${registrationError}" />
				</div>
			</c:if>

			<form:form modelAttribute="registrationDTO" method="post"
				action="${pageContext.request.contextPath}/register">

				<input type="hidden" name="${_csrf.parameterName}"
					value="${_csrf.token}" />

				<div class="mb-3">
					<label class="form-label">Full Name</label>

					<form:input path="fullName" type="text" cssClass="form-control"
						placeholder="Enter your full name" required="required"
						minlength="3" maxlength="100" autocomplete="name" />

					<form:errors path="fullName" cssClass="error" />
				</div>

				<div class="mb-3">
					<label class="form-label">Email Address</label>

					<form:input path="email" type="email" cssClass="form-control"
						placeholder="Enter your email" required="required" maxlength="150"
						autocomplete="email" />

					<form:errors path="email" cssClass="error" />
				</div>

				<div class="mb-3">
					<label class="form-label">Mobile Number</label>

					<form:input path="phone" type="tel" cssClass="form-control"
						placeholder="Enter mobile number" autocomplete="tel" />

					<form:errors path="phone" cssClass="error" />
				</div>

				<div class="mb-3">
					<label class="form-label">Password</label>

					<form:password path="password" cssClass="form-control"
						placeholder="Create password" autocomplete="new-password" />

					<form:errors path="password" cssClass="error" />
				</div>

				<div class="mb-3">
					<label class="form-label">Confirm Password</label>

					<form:password path="confirmPassword" cssClass="form-control"
						placeholder="Confirm password" autocomplete="new-password" />

					<form:errors path="confirmPassword" cssClass="error" />
				</div>

				<div class="form-check mb-4">
					<form:checkbox path="anonymousDisplay" cssClass="form-check-input" />

					<label class="form-check-label"> Display my complaints
						anonymously to the public </label>
				</div>

				<button type="submit" class="btn btn-primary w-100">Create
					Account</button>

			</form:form>

			<div class="text-center mt-4">
				<span class="subtitle">Already registered?</span> <a
					href="${pageContext.request.contextPath}/login" class="login-link">
					Login here </a>
			</div>

		</div>

	</div>

</body>
</html>