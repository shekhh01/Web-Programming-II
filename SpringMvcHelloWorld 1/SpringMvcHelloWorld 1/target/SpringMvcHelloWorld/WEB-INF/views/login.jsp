<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #f5f5f5;
        }

        .login-box {
            max-width: 400px;
            margin: auto;
            margin-top: 80px;
            padding: 30px;
            background: white;
            border-radius: 10px;
            box-shadow: 0px 0px 10px rgba(0,0,0,0.1);
        }
    </style>
</head>

<body>

<div class="login-box">

    <h3 class="text-center mb-4">Login</h3>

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

    <!-- LOGIN FORM -->
    <form action="${pageContext.request.contextPath}/login" method="post">

        <!-- EMAIL (FIXED from username) -->
        <div class="mb-3">
            <label>Email</label>
            <input type="email" name="email" class="form-control" required>
        </div>

        <!-- PASSWORD -->
        <div class="mb-3">
            <label>Password</label>
            <input type="password" name="password" class="form-control" required>
        </div>

        <button type="submit" class="btn btn-primary w-100">
            Login
        </button>

    </form>

    <p class="mt-3 text-center">
        Don’t have an account?
        <a href="${pageContext.request.contextPath}/register">
            Register here
        </a>
    </p>

</div>

</body>
</html>