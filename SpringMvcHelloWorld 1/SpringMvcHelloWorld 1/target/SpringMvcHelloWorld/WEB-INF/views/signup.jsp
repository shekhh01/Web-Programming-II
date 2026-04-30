<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign Up</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .error-banner {
            background-color: #ffebee;
            color: #d32f2f;
            padding: 12px;
            border-radius: 6px;
            margin-bottom: 16px;
        }
        .login-link {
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
        <h1>Create Account</h1>

        <% if (request.getAttribute("error") != null) { %>
            <div class="error-banner">${error}</div>
        <% } %>

        <form id="signupForm">
            <label for="username">Username</label>
            <input type="text" id="username" name="username" required>

            <label for="email">Email</label>
            <input type="email" id="email" name="email" required>

            <label for="password">Password (min 6 characters)</label>
            <input type="password" id="password" name="password" required minlength="6">

            <button type="submit">Sign Up</button>
        </form>

        <script>
            document.getElementById('signupForm').addEventListener('submit', function(e) {
                e.preventDefault();

                var errorBanner = document.querySelector('.error-banner');
                if (errorBanner) errorBanner.remove();

                var payload = {
                    username: document.getElementById('username').value,
                    password: document.getElementById('password').value,
                    email: document.getElementById('email').value
                };

                fetch('${pageContext.request.contextPath}/api/auth/register', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify(payload)
                })
                .then(function(res) { return res.json().then(function(data) { return { ok: res.ok, data: data }; }); })
                .then(function(result) {
                    if (result.ok) {
                        window.location.href = '${pageContext.request.contextPath}/login?registered=true';
                    } else {
                        var banner = document.createElement('div');
                        banner.className = 'error-banner';
                        banner.textContent = result.data.message;
                        document.querySelector('h1').insertAdjacentElement('afterend', banner);
                    }
                })
                .catch(function() {
                    var banner = document.createElement('div');
                    banner.className = 'error-banner';
                    banner.textContent = 'Registration failed. Please try again.';
                    document.querySelector('h1').insertAdjacentElement('afterend', banner);
                });
            });
        </script>

        <div class="login-link">
            Already have an account? <a href="${pageContext.request.contextPath}/login">Log in</a>
        </div>
    </div>
</body>
</html>