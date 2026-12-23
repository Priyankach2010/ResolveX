
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ResolveX - Citizen Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#">
            ResolveX
        </a>

        <form action="${pageContext.request.contextPath}/logout"
              method="post">

            <input type="hidden"
                   name="${_csrf.parameterName}"
                   value="${_csrf.token}">

            <button type="submit" class="btn btn-light">
                Logout
            </button>
        </form>
    </div>
</nav>

<div class="container mt-5">

    <div class="mb-4">
        <h2>Welcome, ${citizenName}!</h2>

        <p class="text-muted">
            Welcome to your ResolveX citizen dashboard.
            Report public issues and track their resolution.
        </p>
    </div>

    <div class="row g-4">

        <div class="col-md-4">
            <div class="card shadow-sm h-100">
                <div class="card-body">
                    <h5>Submit a Complaint</h5>

                    <p class="text-muted">
                        Report a public issue in your area.
                    </p>

                    <a href="#" class="btn btn-primary">
                        Submit Complaint
                    </a>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card shadow-sm h-100">
                <div class="card-body">
                    <h5>My Complaints</h5>

                    <p class="text-muted">
                        View complaints submitted by you.
                    </p>

                    <a href="#" class="btn btn-primary">
                        View Complaints
                    </a>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card shadow-sm h-100">
                <div class="card-body">
                    <h5>Track Complaints</h5>

                    <p class="text-muted">
                        Follow the progress of reported issues.
                    </p>

                    <a href="#" class="btn btn-primary">
                        Track Status
                    </a>
                </div>
            </div>
        </div>

    </div>

</div>

</body>
</html>
