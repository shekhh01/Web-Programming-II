<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #f5f5f5;
        }

        .register-box {
            max-width: 450px;
            margin: auto;
            margin-top: 70px;
            padding: 30px;
            background: white;
            border-radius: 10px;
            box-shadow: 0px 0px 10px rgba(0,0,0,0.1);
        }
    </style>
</head>

<body>

<div class="register-box">

    <h3 class="text-center mb-4">Register</h3>

    <!-- SUCCESS MESSAGE -->
    <%
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <div class="alert alert-success">
            <%= msg %>
        </div>
    <%
        }
    %>

    <!-- ERROR MESSAGE -->
    <%
        String error = (String) request.getAttribute("error");
        if (error != null) {
    %>
        <div class="alert alert-danger">
            <%= error %>
        </div>
    <%
        }
    %>

    <!-- REGISTER FORM -->
    <form action="${pageContext.request.contextPath}/register" method="post">

        <!-- NAME -->
        <div class="mb-3">
            <label>Full Name</label>
            <input type="text" name="fullname" class="form-control" required>
        </div>

        <!-- EMAIL -->
        <div class="mb-3">
            <label>Email</label>
            <input type="email" name="email" class="form-control" required>
        </div>

        <!-- PHONE (Added from Employee info) -->
        <div class="mb-3">
            <label>Phone Number</label>
            <input type="text" name="phone" class="form-control" required>
        </div>

        <!-- POSITION (Added from Employee info) -->
        <div class="mb-3">
            <label>Position</label>
            <input type="text" name="position" class="form-control" required>
        </div>

        <!-- PASSWORD -->
        <div class="mb-3">
            <label>Password</label>
            <input type="password" name="password" class="form-control" required>
        </div>

        <button type="submit" class="btn btn-success w-100">
            Register
        </button>

    </form>

    <p class="mt-3 text-center">
        Already have an account?
        <a href="${pageContext.request.contextPath}/login">
            Login here
        </a>
    </p>

</div>

</body>
</html>