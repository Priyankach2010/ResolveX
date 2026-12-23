
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Login | ResolveX</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f1f5f2;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: Arial, sans-serif;
        }

        .login-card {
            width: 100%;
            max-width: 430px;
            background: white;
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0 5px 25px rgba(0, 0, 0, 0.08);
        }

        .brand {
            color: #405b38;
            font-size: 30px;
            font-weight: bold;
        }

        .subtitle {
            color: #777;
            font-size: 14px;
        }

        .form-control {
            padding: 12px;
        }

        .btn-login {
            background: #405b38;
            color: white;
            padding: 12px;
            font-weight: 600;
        }

        .btn-login:hover {
            background: #30462a;
            color: white;
        }

        .register-link {
            color: #405b38;
            font-weight: 600;
            text-decoration: none;
        }

        .register-link:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

<div class="login-card">

    <div class="text-center mb-4">

        <h1 class="brand">ResolveX</h1>

        <p class="subtitle">
            AI-Powered Public Issue Reporting & Resolution Platform
        </p>

        <h4 class="mt-4">Welcome Back</h4>

        <p class="text-muted">
            Login to access your account
        </p>

    </div>

    <!-- Login Error -->
    <c:if test="${param.error != null}">
        <div class="alert alert-danger" role="alert">
            Invalid email or password. Please try again.
        </div>
    </c:if>

    <!-- Logout Success -->
    <c:if test="${param.logout != null}">
        <div class="alert alert-success" role="alert">
            You have been logged out successfully.
        </div>
    </c:if>

    <!-- Login Form -->
    <form action="${pageContext.request.contextPath}/login"
          method="post">

        <!-- CSRF Token -->
        <input type="hidden"
               name="${_csrf.parameterName}"
               value="${_csrf.token}">

        <!-- Email -->
        <div class="mb-3">

            <label for="username" class="form-label">
                Email Address
            </label>

            <input type="email"
                   class="form-control"
                   id="username"
                   name="username"
                   placeholder="Enter your registered email"
                   required
                   autocomplete="username">

        </div>

        <!-- Password -->
        <div class="mb-3">

            <label for="password" class="form-label">
                Password
            </label>

            <input type="password"
                   class="form-control"
                   id="password"
                   name="password"
                   placeholder="Enter your password"
                   required
                   autocomplete="current-password">

        </div>

        <!-- Submit -->
        <div class="d-grid mt-4">

            <button type="submit" class="btn btn-login">
                Login
            </button>

        </div>

    </form>

    <!-- Registration -->
    <div class="text-center mt-4">

        <p class="text-muted mb-0">
            Don't have an account?

            <a href="${pageContext.request.contextPath}/register"
               class="register-link">
                Register here
            </a>
        </p>

    </div>

</div>

</body>
</html>
