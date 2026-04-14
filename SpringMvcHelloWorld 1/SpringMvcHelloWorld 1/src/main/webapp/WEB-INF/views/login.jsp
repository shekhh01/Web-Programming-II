<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .success-banner {
            background-color: #e8f5e9;
            color: #2e7d32;
            padding: 12px;
            border-radius: 6px;
            margin-bottom: 16px;
        }
        .error-banner {
            background-color: #ffebee;
            color: #d32f2f;
            padding: 12px;
            border-radius: 6px;
            margin-bottom: 16px;
        }
        .signup-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            font-size: 0.95rem;
        }

        input[type="password"] {
            width: 100%;
            padding: 10px 12px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 1rem;
            box-sizing: border-box;
        }

        input[type="password"]:focus {
            outline: none;
            border-color: #2e7d32;
            box-shadow: 0 0 4px rgba(46, 125, 50, 0.3);
        }
    </style>
</head>
<body>
    <div class="card">
        <h1>Login</h1>

        <% if (request.getParameter("registered") != null) { %>
            <div class="success-banner">Account created successfully! Please log in.</div>
        <% } %>

        <% if (request.getParameter("loggedOut") != null) { %>
            <div class="success-banner">You have been logged out.</div>
        <% } %>

        <% if (request.getAttribute("error") != null) { %>
            <div class="error-banner">${error}</div>
        <% } %>

        <form method="post" action="${pageContext.request.contextPath}/login">
            <label for="username">Username</label>
            <input type="text" id="username" name="username" required>

            <label for="password">Password</label>
            <input type="password" id="password" name="password" required>

            <button type="submit">Log In</button>
        </form>

        <div class="signup-link">
            Don't have an account? <a href="${pageContext.request.contextPath}/signup">Sign up</a>
        </div>
    </div>
</body>
</html>
