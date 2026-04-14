<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>User Registration</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Custom CSS -->
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">

</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark" style="background: linear-gradient(90deg,#163029,#1F3D36);">
    <div class="container">

        <a class="navbar-brand" href="${pageContext.request.contextPath}/index.jsp">
            Elegant Interior Designs
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <ul class="navbar-nav">

                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/index.jsp">Home</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link active" href="#">Register</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="login.jsp">Login</a>
                </li>

            </ul>
        </div>

    </div>
</nav>

<!-- Register Section -->
<div class="container mt-5 mb-5">

    <div class="row justify-content-center">
        <div class="col-md-7">

            <div class="card shadow p-4">

                <h2 class="text-center mb-4">User Registration</h2>

                <!-- Spring Form -->
                <form:form action="${pageContext.request.contextPath}/user-register"
                           modelAttribute="user"
                           method="post">

                    <div class="mb-3">
                        <form:label path="username">Username</form:label>
                        <form:input path="username" cssClass="form-control" required="required"/>
                    </div>

                    <div class="mb-3">
                        <form:label path="firstName">First Name</form:label>
                        <form:input path="firstName" cssClass="form-control" required="required"/>
                    </div>

                    <div class="mb-3">
                        <form:label path="lastName">Last Name</form:label>
                        <form:input path="lastName" cssClass="form-control" required="required"/>
                    </div>

                    <div class="mb-3">
                        <form:label path="email">Email</form:label>
                        <form:input path="email" type="email" cssClass="form-control" required="required"/>
                    </div>

                    <div class="mb-3">
                        <form:label path="password">Password</form:label>
                        <form:password path="password" cssClass="form-control" required="required"/>
                    </div>

                    <div class="d-grid">
                        <button type="submit" class="btn btn-primary">
                            Register
                        </button>
                    </div>

                </form:form>

                <!-- Back to Home -->
                <div class="text-center mt-4">
                    <a href="${pageContext.request.contextPath}/index.jsp" class="text-decoration-none">
                        ← Back to Home
                    </a>
                </div>

            </div>

        </div>
    </div>

</div>

<!-- Footer -->
<footer class="text-center text-white py-3"
        style="background: linear-gradient(90deg,#163029,#1F3D36);">

    © 2026 Elegant Interior Designs by Heena Shekh

</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>