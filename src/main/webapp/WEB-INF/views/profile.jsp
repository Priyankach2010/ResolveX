<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Profile | ResolveX</title>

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

/* Profile Card */
.profile-card {
	max-width: 760px;
	margin: 45px auto;
	background: var(--card);
	border: 1px solid var(--border);
	border-radius: 12px;
	box-shadow: 0 5px 20px rgba(27, 54, 93, 0.08);
}

.profile-heading {
	color: var(--primary);
	font-weight: 700;
}

.profile-subtitle {
	color: var(--muted);
	font-size: 14px;
}

.profile-item {
	background: #FFFFFF;
	border: 1px solid var(--border);
	border-radius: 8px;
	padding: 16px;
	height: 100%;
}

.profile-label {
	color: var(--muted);
	font-size: 13px;
	margin-bottom: 7px;
	font-weight: 600;
}

.profile-value {
	color: var(--text);
	font-size: 15px;
	font-weight: 600;
	overflow-wrap: anywhere;
}

.role-badge {
	display: inline-block;
	background: #EAF0F6;
	color: var(--primary);
	padding: 5px 12px;
	border-radius: 20px;
	font-size: 12px;
	font-weight: 600;
}

.btn-primary {
	background: var(--primary);
	border-color: var(--primary);
	border-radius: 7px;
	padding: 10px 18px;
	font-weight: 600;
}

.btn-primary:hover {
	background: var(--primary-hover);
	border-color: var(--primary-hover);
}

hr {
	border-color: var(--border);
}

@media ( max-width : 576px) {
	.profile-card {
		margin: 25px auto;
	}
	.profile-card .card-body {
		padding: 22px !important;
	}
	.navbar .container {
		gap: 12px;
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

	<!-- Profile Content -->
	<div class="container">

		<div class="card profile-card">

			<div class="card-body p-4 p-md-5">

				<h2 class="profile-heading mb-1">My Profile</h2>

				<p class="profile-subtitle mb-4">Your ResolveX account
					information</p>

				<div class="row g-3">

					<!-- Full Name -->
					<div class="col-md-6">

						<div class="profile-item">

							<div class="profile-label">Full Name</div>

							<div class="profile-value">
								<c:out value="${user.fullName}" />
							</div>

						</div>

					</div>

					<!-- Email -->
					<div class="col-md-6">

						<div class="profile-item">

							<div class="profile-label">Email Address</div>

							<div class="profile-value">
								<c:out value="${user.email}" />
							</div>

						</div>

					</div>

					<!-- Mobile Number -->
					<div class="col-md-6">

						<div class="profile-item">

							<div class="profile-label">Mobile Number</div>

							<div class="profile-value">

								<c:choose>

									<c:when test="${not empty user.phone}">
										<c:out value="${user.phone}" />
									</c:when>

									<c:otherwise>
                                    Not provided
                                </c:otherwise>

								</c:choose>

							</div>

						</div>

					</div>

					<!-- Account Role -->
					<div class="col-md-6">

						<div class="profile-item">

							<div class="profile-label">Account Role</div>

							<div class="profile-value">

								<span class="role-badge"> <c:out value="${user.role}" />
								</span>

							</div>

						</div>

					</div>

					<!-- Public Display Preference -->
					<div class="col-md-6">

						<div class="profile-item">

							<div class="profile-label">Public Display Preference</div>

							<div class="profile-value">

								<c:choose>

									<c:when test="${user.anonymousDisplay}">
                                    Anonymous
                                </c:when>

									<c:otherwise>
                                    Name may be displayed
                                </c:otherwise>

								</c:choose>

							</div>

						</div>

					</div>

					<!-- Account Created -->
					<div class="col-md-6">

						<div class="profile-item">

							<div class="profile-label">Account Created</div>

							<div class="profile-value">
								<c:out value="${user.createdAt}" />
							</div>

						</div>

					</div>

				</div>

				<hr class="my-4">

				<a href="${pageContext.request.contextPath}/citizen/dashboard"
					class="btn btn-primary"> Back to Dashboard </a>

			</div>

		</div>

	</div>

</body>
</html>