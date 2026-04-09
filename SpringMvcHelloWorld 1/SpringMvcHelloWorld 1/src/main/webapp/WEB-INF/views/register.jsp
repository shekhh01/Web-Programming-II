<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Registration</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
<div class="container mt-5">
    <h2 class="text-center mb-4">User Registration</h2>

    <!-- Spring Form -->
    <form:form action="${pageContext.request.contextPath}/user-register" modelAttribute="user" method="post">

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
            <form:input path="email" cssClass="form-control" type="email" required="required"/>
        </div>

        <div class="mb-3">
            <form:label path="password">Password</form:label>
            <form:password path="password" cssClass="form-control" required="required"/>
        </div>

        <div class="text-center">
            <button type="submit" class="btn btn-primary">Register</button>
        </div>
    </form:form>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>