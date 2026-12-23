<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Login | ResolveX</title>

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
	min-height: 100vh;
	display: flex;
	align-items: center;
	justify-content: center;
	font-family: Arial, sans-serif;
	color: var(--text);
	padding: 20px;
}

.login-card {
	width: 100%;
	max-width: 440px;
	background: var(--card);
	padding: 38px;
	border: 1px solid var(--border);
	border-radius: 12px;
	box-shadow: 0 5px 20px rgba(27, 54, 93, 0.08);
}

.brand {
	color: var(--primary);
	font-size: 30px;
	font-weight: bold;
	letter-spacing: 0.5px;
}

.subtitle {
	color: var(--muted);
	font-size: 14px;
	line-height: 1.5;
}

.welcome-title {
	color: var(--text);
	font-weight: 600;
}

.form-label {
	color: var(--text);
	font-size: 14px;
	font-weight: 600;
	margin-bottom: 7px;
}

.form-control {
	padding: 11px 12px;
	border: 1px solid var(--border);
	border-radius: 7px;
	font-size: 14px;
}

.form-control:focus {
	border-color: var(--primary);
	box-shadow: 0 0 0 0.2rem rgba(27, 54, 93, 0.12);
}

.btn-login {
	background: var(--primary);
	color: #FFFFFF;
	padding: 11px;
	font-weight: 600;
	border: 1px solid var(--primary);
	border-radius: 7px;
	transition: 0.2s ease;
}

.btn-login:hover {
	background: var(--primary-hover);
	border-color: var(--primary-hover);
	color: #FFFFFF;
}

.register-link {
	color: var(--primary);
	font-weight: 600;
	text-decoration: none;
}

.register-link:hover {
	color: var(--primary-hover);
	text-decoration: underline;
}

.alert {
	font-size: 13px;
	border-radius: 7px;
}

@media ( max-width : 576px) {
	.login-card {
		padding: 28px 22px;
	}
}
</style>
</head>

<body>

	<div class="login-card">

		<div class="text-center mb-4">

			<h1 class="brand">ResolveX</h1>

			<p class="subtitle">AI-Powered Public Issue Reporting &amp;
				Resolution Platform</p>

			<h4 class="welcome-title mt-4">Welcome Back</h4>

			<p class="subtitle">Login to access your account</p>

		</div>

		<!-- Login Error -->
		<c:if test="${param.error != null}">
			<div class="alert alert-danger" role="alert">Invalid email or
				password. Please try again.</div>
		</c:if>

		<!-- Registration Success -->
		<c:if test="${param.registered != null}">
			<div class="alert alert-success" role="alert">Registration
				successful! Please log in with your registered email and password.</div>
		</c:if>

		<!-- Logout Success -->
		<c:if test="${param.logout != null}">
			<div class="alert alert-success" role="alert">You have been
				logged out successfully.</div>
		</c:if>

		<!-- Login Form -->
		<form action="${pageContext.request.contextPath}/login" method="post">

			<!-- CSRF Token -->
			<input type="hidden" name="${_csrf.parameterName}"
				value="${_csrf.token}">

			<!-- Email -->
			<div class="mb-3">

				<label for="username" class="form-label"> Email Address </label> <input
					type="email" class="form-control" id="username" name="username"
					placeholder="Enter your registered email" required
					autocomplete="username">

			</div>

			<!-- Password -->
			<div class="mb-3">

				<label for="password" class="form-label"> Password </label> <input
					type="password" class="form-control" id="password" name="password"
					placeholder="Enter your password" required
					autocomplete="current-password">

			</div>

			<!-- Submit -->
			<div class="d-grid mt-4">

				<button type="submit" class="btn btn-login">Login</button>

			</div>

		</form>

		<!-- Registration -->
		<div class="text-center mt-4">

			<p class="subtitle mb-0">
				Don't have an account? <a
					href="${pageContext.request.contextPath}/register"
					class="register-link"> Register here </a>
			</p>

		</div>

	</div>

</body>
</html>