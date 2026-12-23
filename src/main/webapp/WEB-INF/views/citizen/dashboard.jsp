<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Citizen Dashboard | ResolveX</title>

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
}

/* Navbar */
.navbar {
	background: var(--primary);
	padding: 13px 0;
}

.navbar-brand {
	font-size: 22px;
	letter-spacing: 0.5px;
}

.nav-link-btn {
	border: 1px solid rgba(255, 255, 255, 0.7);
	color: #FFFFFF;
	border-radius: 6px;
	padding: 7px 14px;
	font-size: 13px;
	text-decoration: none;
	transition: 0.2s ease;
}

.nav-link-btn:hover {
	background: #FFFFFF;
	color: var(--primary);
}

.logout-btn {
	background: #FFFFFF;
	color: var(--primary);
	border: 1px solid #FFFFFF;
	border-radius: 6px;
	padding: 7px 14px;
	font-size: 13px;
	font-weight: 600;
}

.logout-btn:hover {
	background: #EAF0F6;
	color: var(--primary);
}

/* Welcome Card */
.welcome-card {
	background: var(--card);
	border: 1px solid var(--border);
	border-radius: 12px;
	box-shadow: 0 5px 20px rgba(27, 54, 93, 0.06);
}

.welcome-heading {
	color: var(--primary);
	font-weight: 700;
}

.welcome-description {
	color: var(--muted);
	font-size: 14px;
	line-height: 1.6;
}

/* Feature Cards */
.feature-card {
	background: var(--card);
	border: 1px solid var(--border);
	border-radius: 12px;
	height: 100%;
	box-shadow: 0 5px 20px rgba(27, 54, 93, 0.06);
	transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.feature-card:hover {
	transform: translateY(-4px);
	box-shadow: 0 8px 24px rgba(27, 54, 93, 0.12);
}

.feature-card h5 {
	color: var(--primary);
	font-weight: 700;
	margin-bottom: 12px;
}

.feature-card p {
	color: var(--muted);
	font-size: 14px;
	min-height: 45px;
	line-height: 1.6;
}

.btn-resolvex {
	background: var(--primary);
	color: #FFFFFF;
	border: 1px solid var(--primary);
	border-radius: 7px;
	padding: 9px 16px;
	font-size: 13px;
	font-weight: 600;
}

.btn-resolvex:hover {
	background: var(--primary-hover);
	border-color: var(--primary-hover);
	color: #FFFFFF;
}

.btn-resolvex.disabled {
	background: #EAF0F6;
	border-color: var(--border);
	color: var(--muted);
	opacity: 1;
	cursor: not-allowed;
}

.section-heading {
	color: var(--primary);
	font-weight: 700;
}

@media ( max-width : 576px) {
	.navbar .container {
		gap: 12px;
	}
	main.container {
		padding-top: 25px !important;
	}
}
</style>

</head>

<body>

	<!-- Navbar -->
	<nav class="navbar navbar-expand-lg navbar-dark">

		<div class="container">

			<a class="navbar-brand fw-bold"
				href="${pageContext.request.contextPath}/citizen/dashboard">
				ResolveX </a>

			<div class="d-flex align-items-center gap-2">

				<a class="nav-link-btn"
					href="${pageContext.request.contextPath}/citizen/dashboard">
					Dashboard </a> <a class="nav-link-btn"
					href="${pageContext.request.contextPath}/profile"> Profile </a>

				<form action="${pageContext.request.contextPath}/logout"
					method="post" class="m-0">

					<input type="hidden" name="${_csrf.parameterName}"
						value="${_csrf.token}">

					<button type="submit" class="logout-btn">Logout</button>

				</form>

			</div>

		</div>

	</nav>

	<!-- Dashboard Content -->
	<main class="container py-5">

		<!-- Welcome Section -->
		<div class="card welcome-card mb-4">

			<div class="card-body p-4">

				<h2 class="welcome-heading mb-2">
					Welcome,
					<c:out value="${citizen.fullName}" />
					!
				</h2>

				<p class="welcome-description mb-2">Welcome to your ResolveX
					citizen dashboard. Report public issues and follow their progress.
				</p>

				<p class="welcome-description mb-0">
					Signed in as: <strong> <c:out value="${citizen.email}" />
					</strong>
				</p>

			</div>

		</div>

		<!-- Dashboard Features -->
		<h4 class="section-heading mb-4">Your Dashboard</h4>

		<div class="row g-4">

			<!-- Submit Complaint -->
			<div class="col-md-4">

				<div class="card feature-card">

					<div class="card-body p-4">

						<h5>Submit a Complaint</h5>

						<p>Report a public issue in your area and help make your
							community better.</p>

						<span class="btn btn-resolvex disabled"> Coming soon </span>

					</div>

				</div>

			</div>

			<!-- My Complaints -->
			<div class="col-md-4">

				<div class="card feature-card">

					<div class="card-body p-4">

						<h5>My Complaints</h5>

						<p>View complaints submitted by you and check their resolution
							progress.</p>

						<span class="btn btn-resolvex disabled"> Coming soon </span>

					</div>

				</div>

			</div>

			<!-- My Profile -->
			<div class="col-md-4">

				<div class="card feature-card">

					<div class="card-body p-4">

						<h5>My Profile</h5>

						<p>View your account details and personal information.</p>

						<a href="${pageContext.request.contextPath}/profile"
							class="btn btn-resolvex"> View Profile </a>

					</div>

				</div>

			</div>

		</div>

	</main>

</body>
</html>