<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Citizen Dashboard | ResolveX</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f3f6fb;
            font-family: Arial, sans-serif;
        }

        .navbar {
            background: #17365d;
        }

        .welcome-card {
            background: white;
            border: 0;
            border-radius: 14px;
        }

        .feature-card {
            border: 0;
            border-radius: 14px;
            height: 100%;
        }

        .btn-resolvex {
            background: #147d78;
            color: white;
        }

        .btn-resolvex:hover {
            background: #106661;
            color: white;
        }
    </style>

</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark">

    <div class="container">

        <a class="navbar-brand fw-bold"
           href="${pageContext.request.contextPath}/citizen/dashboard">
            ResolveX
        </a>

        <div class="d-flex align-items-center gap-2">

            <a class="btn btn-outline-light btn-sm"
               href="${pageContext.request.contextPath}/citizen/dashboard">
                Dashboard
            </a>

            <a class="btn btn-outline-light btn-sm"
               href="${pageContext.request.contextPath}/profile">
                Profile
            </a>

            <form action="${pageContext.request.contextPath}/logout"
                  method="post" class="m-0">

                <input type="hidden"
                       name="${_csrf.parameterName}"
                       value="${_csrf.token}">

                <button type="submit" class="btn btn-light btn-sm">
                    Logout
                </button>

            </form>

        </div>
    </div>

</nav>

<main class="container py-5">

    <div class="card welcome-card shadow-sm mb-4">

        <div class="card-body p-4">

            <h2 class="mb-2">
                Welcome, <c:out value="${citizen.fullName}"/>!
            </h2>

            <p class="text-muted mb-1">
                Welcome to your ResolveX citizen dashboard.
                Report public issues and follow their progress.
            </p>

            <p class="text-muted mb-0">
                Signed in as:
                <c:out value="${citizen.email}"/>
            </p>

        </div>
    </div>

    <div class="row g-4">

        <div class="col-md-4">

            <div class="card feature-card shadow-sm">

                <div class="card-body p-4">

                    <h5>Submit a Complaint</h5>

                    <p class="text-muted">
                        Report a public issue in your area.
                    </p>

                    <span class="btn btn-resolvex disabled">
                        Coming soon
                    </span>

                </div>
            </div>
        </div>

        <div class="col-md-4">

            <div class="card feature-card shadow-sm">

                <div class="card-body p-4">

                    <h5>My Complaints</h5>

                    <p class="text-muted">
                        View complaints submitted by you.
                    </p>

                    <span class="btn btn-resolvex disabled">
                        Coming soon
                    </span>

                </div>
            </div>
        </div>

        <div class="col-md-4">

            <div class="card feature-card shadow-sm">

                <div class="card-body p-4">

                    <h5>My Profile</h5>

                    <p class="text-muted">
                        View your account and personal information.
                    </p>

                    <a href="${pageContext.request.contextPath}/profile"
                       class="btn btn-resolvex">
                        View Profile
                    </a>

                </div>
            </div>
        </div>

    </div>

</main>

</body>
</html>