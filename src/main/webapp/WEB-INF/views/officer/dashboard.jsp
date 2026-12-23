<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Officer Dashboard | ResolveX</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>

/* ================= THEME COLORS ================= */
:root {
	--primary: #1B365D;
	--primary-hover: #294B78;
	--background: #F8FAFA;
	--white: #FFFFFF;
	--border: #DCE4ED;
	--text: #26364A;
	--muted: #758397;
}

/* ================= GENERAL ================= */
body {
	background-color: var(--background);
	font-family: Arial, sans-serif;
	color: var(--text);
}

.main-content {
	padding: 32px;
}

/* ================= SIDEBAR ================= */
.sidebar {
	min-height: 100vh;
	background-color: var(--primary);
	color: var(--white);
}

.brand {
	font-size: 26px;
	font-weight: bold;
	letter-spacing: 1px;
}

.sidebar a {
	display: block;
	color: #DCE5F0;
	padding: 14px 20px;
	text-decoration: none;
	font-size: 14px;
	border-left: 4px solid transparent;
	transition: 0.2s;
}

.sidebar a:hover, .sidebar a.active {
	background-color: var(--primary-hover);
	color: var(--white);
	border-left: 4px solid var(--white);
}

/* ================= HEADINGS ================= */
.page-title {
	color: var(--primary);
	font-weight: bold;
}

.page-subtitle {
	color: var(--muted);
	font-size: 14px;
}

/* ================= CARDS ================= */
.stat-card, .section-card {
	background-color: var(--white);
	border: 1px solid var(--border);
	border-radius: 12px;
	box-shadow: 0 3px 12px rgba(27, 54, 93, 0.05);
}

.stat-card {
	padding: 22px;
	height: 100%;
	transition: 0.2s;
}

.stat-card:hover {
	transform: translateY(-3px);
	box-shadow: 0 5px 16px rgba(27, 54, 93, 0.10);
}

.stat-card h6 {
	color: var(--muted);
	font-size: 14px;
	margin-top: 12px;
}

.stat-card h2 {
	color: var(--primary);
	font-weight: bold;
	margin-top: 10px;
}

.stat-icon {
	font-size: 27px;
}

.section-card {
	padding: 24px;
}

.section-title {
	color: var(--primary);
	font-weight: bold;
}

/* ================= TABLE ================= */
.table {
	margin-bottom: 0;
}

.table thead th {
	background-color: #F0F4F8;
	color: var(--primary);
	font-size: 13px;
	font-weight: 600;
	padding: 14px;
	border-bottom: 1px solid var(--border);
}

.table tbody td {
	color: var(--text);
	font-size: 14px;
	padding: 14px;
	vertical-align: middle;
}

.table tbody tr:hover {
	background-color: #F5F8FC;
}

/* ================= BADGES ================= */
.role-badge {
	background-color: #E8EEF6;
	color: var(--primary);
	padding: 9px 14px;
	border-radius: 6px;
	font-weight: 600;
}

/* ================= LOGOUT ================= */
.logout-link {
	margin-top: 30px;
	padding: 0 20px;
}

.logout-button {
	color: white;
	background: transparent;
	border: none;
	padding: 10px 0;
	font-size: 14px;
}

.logout-button:hover {
	color: #DCE5F0;
}

/* ================= FOOTER ================= */
footer {
	color: var(--muted);
	font-size: 13px;
}

/* ================= RESPONSIVE ================= */
@media ( max-width : 768px) {
	.sidebar {
		min-height: auto;
	}
	.main-content {
		padding: 18px;
	}
}
</style>
</head>

<body>

	<div class="container-fluid">
		<div class="row">

			<!-- SIDEBAR -->

			<div class="col-md-2 sidebar p-0">

				<div class="text-center py-4">
					<div class="brand">ResolveX</div>
					<small class="text-white-50">Officer Panel</small>
				</div>

				<a href="${pageContext.request.contextPath}/officer/dashboard"
					class="active"> Dashboard </a> <a href="#">Assigned Complaints</a>

				<a href="#">Department</a> <a href="#">Profile</a>

				<!-- SECURE LOGOUT -->

				<form action="${pageContext.request.contextPath}/logout"
					method="post" class="logout-link">

					<input type="hidden" name="${_csrf.parameterName}"
						value="${_csrf.token}" />

					<button type="submit" class="logout-button">Logout</button>

				</form>

			</div>


			<!-- MAIN CONTENT -->

			<div class="col-md-10 main-content">

				<!-- HEADER -->

				<div
					class="d-flex justify-content-between align-items-center flex-wrap mb-4">

					<div>
						<h2 class="page-title">Officer Dashboard</h2>

						<p class="page-subtitle">Welcome, Department Officer!</p>
					</div>

					<div>
						<span class="role-badge"> Department Officer </span>
					</div>

				</div>


				<!-- DEPARTMENT -->

				<div class="section-card mb-4">

					<h6 class="section-title mb-2">Assigned Department</h6>

					<p class="mb-0">Municipal Administration Department</p>

				</div>


				<!-- STATISTICS -->

				<div class="row g-4">

					<div class="col-md-3 col-sm-6">
						<div class="stat-card">

							<span class="stat-icon">📋</span>

							<h6>Total Assigned</h6>

							<h2>24</h2>

							<small style="color: var(--primary);"> All assigned
								complaints </small>

						</div>
					</div>


					<div class="col-md-3 col-sm-6">
						<div class="stat-card">

							<span class="stat-icon">⏳</span>

							<h6>Pending</h6>

							<h2>10</h2>

							<small class="text-warning"> Awaiting action </small>

						</div>
					</div>


					<div class="col-md-3 col-sm-6">
						<div class="stat-card">

							<span class="stat-icon">🔄</span>

							<h6>In Progress</h6>

							<h2>8</h2>

							<small " style="color: var(--primary);"> Currently
								working </small>

						</div>
					</div>


					<div class="col-md-3 col-sm-6">
						<div class="stat-card">

							<span class="stat-icon">✅</span>

							<h6>Resolved</h6>

							<h2>6</h2>

							<small class="text-success"> Successfully completed </small>

						</div>
					</div>

				</div>


				<!-- RECENT COMPLAINTS -->

				<div class="section-card mt-4">

					<div
						class="d-flex justify-content-between align-items-center flex-wrap mb-3">

						<h5 class="section-title mb-0">Recent Assigned Complaints</h5>

						<a href="#" class="btn btn-primary btn-sm"> View All
							Complaints </a>

					</div>

					<div class="table-responsive">

						<table class="table table-hover">

							<thead>

								<tr>
									<th>Complaint ID</th>
									<th>Title</th>
									<th>Location</th>
									<th>Priority</th>
									<th>Status</th>
								</tr>

							</thead>

							<tbody>

								<tr>
									<td>#101</td>
									<td>Road Damage</td>
									<td>Kukatpally</td>

									<td><span class="badge bg-danger"> High </span></td>

									<td><span class="badge bg-warning text-dark">
											Pending </span></td>
								</tr>


								<tr>
									<td>#102</td>
									<td>Street Light Failure</td>
									<td>Miyapur</td>

									<td><span class="badge bg-warning text-dark">
											Medium </span></td>

									<td><span class="badge"
										style="background-color: var(--primary);"> In Progress
									</span></td>
								</tr>


								<tr>
									<td>#103</td>
									<td>Garbage Collection</td>
									<td>Hitech City</td>

									<td><span class="badge bg-success"> Low </span></td>

									<td><span class="badge bg-success"> Resolved </span></td>
								</tr>

							</tbody>

						</table>

					</div>

				</div>


				<!-- FOOTER -->

				<footer class="text-center mt-4"> © 2026 ResolveX | Public
					Issue Reporting & Resolution Platform </footer>

			</div>

		</div>
	</div>

</body>
</html>