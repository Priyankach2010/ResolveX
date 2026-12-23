<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Profile | ResolveX</title>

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

        .profile-card {
            max-width: 720px;
            margin: 45px auto;
            border: 0;
            border-radius: 15px;
        }

        .profile-label {
            color: #6c757d;
            font-size: .9rem;
            margin-bottom: 4px;
        }

        .profile-value {
            font-weight: 600;
            overflow-wrap: anywhere;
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

<div class="container">

    <div class="card profile-card shadow-sm">

        <div class="card-body p-4 p-md-5">

            <h2 class="mb-1">My Profile</h2>

            <p class="text-muted mb-4">
                Your ResolveX account information
            </p>

            <div class="row g-4">

                <div class="col-md-6">
                    <div class="profile-label">Full Name</div>
                    <div class="profile-value">
                        <c:out value="${user.fullName}"/>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="profile-label">Email Address</div>
                    <div class="profile-value">
                        <c:out value="${user.email}"/>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="profile-label">Mobile Number</div>

                    <div class="profile-value">
                        <c:choose>
                            <c:when test="${not empty user.phone}">
                                <c:out value="${user.phone}"/>
                            </c:when>

                            <c:otherwise>
                                Not provided
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="profile-label">Account Role</div>
                    <div class="profile-value">
                        <c:out value="${user.role}"/>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="profile-label">
                        Public Display Preference
                    </div>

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

                <div class="col-md-6">
                    <div class="profile-label">Account Created</div>
                    <div class="profile-value">
                        <c:out value="${user.createdAt}"/>
                    </div>
                </div>

            </div>

            <hr class="my-4">

            <a href="${pageContext.request.contextPath}/citizen/dashboard"
               class="btn btn-primary">
                Back to Dashboard
            </a>

        </div>
    </div>
</div>

</body>
</html>