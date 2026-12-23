<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Admin Dashboard | ResolveX</title>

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
	margin: 0;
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
	transition: 0.2s;
	border-left: 4px solid transparent;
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

/* ================= BUTTONS ================= */
.btn-primary {
	background-color: var(--primary);
	border-color: var(--primary);
}

.btn-primary:hover {
	background-color: var(--primary-hover);
	border-color: var(--primary-hover);
}

/* ================= STATISTICS CARDS ================= */
.stat-card {
	background-color: var(--white);
	border: 1px solid var(--border);
	border-radius: 12px;
	padding: 22px;
	height: 100%;
	box-shadow: 0 3px 12px rgba(27, 54, 93, 0.05);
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

/* ================= CONTENT CARDS ================= */
.section-card {
	background-color: var(--white);
	border: 1px solid var(--border);
	border-radius: 12px;
	padding: 24px;
	box-shadow: 0 3px 12px rgba(27, 54, 93, 0.05);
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

/* ================= PROGRESS BAR ================= */
.progress {
	background-color: #E8EDF3;
	border-radius: 10px;
}

.progress-bar {
	border-radius: 10px;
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
	color: #FFFFFF;
	text-decoration: none;
	border: none;
	background: transparent;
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
					<small class="text-white-50">Administration Panel</small>
				</div>

				<a href="${pageContext.request.contextPath}/admin/dashboard"
					class="active"> Dashboard </a> <a href="#">User Management</a> <a
					href="#">Officer Management</a> <a href="#">Department
					Management</a> <a href="#">Complaint Overview</a> <a href="#">Reports
					& Analytics</a> <a href="#">Settings</a>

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
						<h2 class="page-title">Admin Dashboard</h2>

						<p class="page-subtitle">Monitor and manage the ResolveX
							platform.</p>
					</div>

					<div>
						<span class="role-badge"> System Administrator </span>
					</div>

				</div>


				<!-- STATISTICS -->

				<div class="row g-4 mt-2">

					<div class="col-md-3 col-sm-6">
						<div class="stat-card">

							<span class="stat-icon">👥</span>

							<h6>Total Citizens</h6>

							<h2>1,250</h2>

							<small class="text-success"> Registered users </small>

						</div>
					</div>


					<div class="col-md-3 col-sm-6">
						<div class="stat-card">

							<span class="stat-icon">👮</span>

							<h6>Total Officers</h6>

							<h2>45</h2>

							<small class="text-success"> Department officers </small>

						</div>
					</div>


					<div class="col-md-3 col-sm-6">
						<div class="stat-card">

							<span class="stat-icon">📋</span>

							<h6>Total Complaints</h6>

							<h2>850</h2>

							<small style="color: var(--primary);"> Reported issues </small>

						</div>
					</div>


					<div class="col-md-3 col-sm-6">
						<div class="stat-card">

							<span class="stat-icon">✅</span>

							<h6>Resolved Complaints</h6>

							<h2>620</h2>

							<small class="text-success"> Successfully resolved </small>

						</div>
					</div>

				</div>


				<!-- COMPLAINT STATISTICS -->

				<div class="row g-4 mt-3">

					<!-- STATUS OVERVIEW -->

					<div class="col-md-6">

						<div class="section-card">

							<h5 class="section-title mb-4">Complaint Status Overview</h5>

							<div class="mb-4">

								<div class="d-flex justify-content-between">
									<span>Resolved</span> <strong>620</strong>
								</div>

								<div class="progress mt-2" style="height: 10px;">

									<div class="progress-bar bg-success" style="width: 73%;">
									</div>

								</div>

							</div>


							<div class="mb-4">

								<div class="d-flex justify-content-between">
									<span>In Progress</span> <strong>150</strong>
								</div>

								<div class="progress mt-2" style="height: 10px;">

									<div class="progress-bar"
										style="width: 18%; background-color: var(--primary);"></div>

								</div>

							</div>


							<div>

								<div class="d-flex justify-content-between">
									<span>Pending</span> <strong>80</strong>
								</div>

								<div class="progress mt-2" style="height: 10px;">

									<div class="progress-bar bg-warning" style="width: 9%;">
									</div>

								</div>

							</div>

						</div>

					</div>


					<!-- DEPARTMENT OVERVIEW -->

					<div class="col-md-6">

						<div class="section-card">

							<h5 class="section-title mb-4">Department Overview</h5>

							<div class="d-flex justify-content-between mb-4">

								<span>Municipal Administration</span> <span class="badge"
									style="background-color: var(--primary);"> 320 </span>

							</div>


							<div class="d-flex justify-content-between mb-4">

								<span>Electricity Department</span> <span class="badge"
									style="background-color: var(--primary);"> 210 </span>

							</div>


							<div class="d-flex justify-content-between mb-4">

								<span>Water Supply Department</span> <span class="badge"
									style="background-color: var(--primary);"> 180 </span>

							</div>


							<div class="d-flex justify-content-between">

								<span>Roads & Infrastructure</span> <span class="badge"
									style="background-color: var(--primary);"> 140 </span>

							</div>

						</div>

					</div>

				</div>


				<!-- RECENT ACTIVITY -->

				<div class="section-card mt-4">

					<h5 class="section-title mb-3">Recent System Activity</h5>

					<div class="table-responsive">

						<table class="table table-hover">

							<thead>

								<tr>
									<th>Activity ID</th>
									<th>Description</th>
									<th>Department</th>
									<th>Status</th>
								</tr>

							</thead>

							<tbody>

								<tr>
									<td>#ACT101</td>

									<td>New road damage complaint reported</td>

									<td>Municipal Administration</td>

									<td><span class="badge bg-warning text-dark">
											Pending </span></td>
								</tr>


								<tr>
									<td>#ACT102</td>

									<td>Street light complaint updated</td>

									<td>Electricity Department</td>

									<td><span class="badge"
										style="background-color: var(--primary);"> In Progress
									</span></td>
								</tr>


								<tr>
									<td>#ACT103</td>

									<td>Water leakage complaint resolved</td>

									<td>Water Supply Department</td>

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