<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>User Registration - Maybelline</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
<style>
.navbar { background: linear-gradient(135deg, #8d6e63 0%, #6d4c41 100%); }
.btn-pink { background: #8d6e63; color: white; border: none; }
.btn-pink:hover { background: #6d4c41; color: white; }
body { background: #f8f5f2; }
.error-message { color: #d32f2f; font-size: 0.85em; display: none; }
.input-error { border-color: #d32f2f !important; }
.error-banner { background: #ffebee; color: #d32f2f; padding: 10px; border-radius: 5px; margin-bottom: 10px; display: none; }
</style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold fs-3" href="${pageContext.request.contextPath}/home">✨ Maybelline</a>
        <div class="collapse navbar-collapse justify-content-end">
            <ul class="navbar-nav align-items-lg-center gap-2">
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/home">Home</a></li>
                <li class="nav-item"><a class="nav-link active" href="${pageContext.request.contextPath}/user">Register</a></li>
            </ul>
        </div>
    </div>
</nav>

<section class="py-5">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow-sm p-4">
                    <h2 class="fw-bold text-center mb-4" style="color:#6d4c41;">User Registration</h2>
                    <div id="errorBanner" class="error-banner"></div>
                    <form id="registrationForm">

                        <label class="mt-2">First Name</label>
                        <input type="text" id="firstName" class="form-control">
                        <div class="error-message" id="firstName-error"></div>

                        <label class="mt-3">Last Name</label>
                        <input type="text" id="lastName" class="form-control">
                        <div class="error-message" id="lastName-error"></div>

                        <label class="mt-3">Username</label>
                        <input type="text" id="username" class="form-control">
                        <div class="error-message" id="username-error"></div>

                        <label class="mt-3">Password</label>
                        <input type="password" id="password" class="form-control">
                        <div class="error-message" id="password-error"></div>

                        <label class="mt-3">Contact Number</label>
                        <input type="tel" id="contactNumber" class="form-control">
                        <div class="error-message" id="contactNumber-error"></div>

                        <div class="d-grid mt-4">
                            <button type="submit" class="btn btn-pink btn-lg">Submit</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</section>

<footer class="py-4 text-white text-center mt-5" style="background: linear-gradient(135deg, #8d6e63 0%, #6d4c41 100%);">
    <div class="container">
        <p class="mb-2">© 2026 Maybelline Beauty. All rights reserved.</p>
        <div class="d-flex justify-content-center gap-3">
            <a href="#" class="text-white"><i class="bi bi-facebook fs-5"></i></a>
            <a href="#" class="text-white"><i class="bi bi-instagram fs-5"></i></a>
            <a href="#" class="text-white"><i class="bi bi-twitter fs-5"></i></a>
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
document.getElementById("registrationForm").addEventListener("submit", function(e) {
    e.preventDefault();

    document.querySelectorAll(".error-message").forEach(el => { el.style.display = "none"; el.textContent = ""; });
    document.querySelectorAll(".input-error").forEach(el => { el.classList.remove("input-error"); });
    document.getElementById("errorBanner").style.display = "none";

    const data = {
        firstName: document.getElementById("firstName").value,
        lastName: document.getElementById("lastName").value,
        username: document.getElementById("username").value,
        password: document.getElementById("password").value,
        contactNumber: document.getElementById("contactNumber").value
    };

    fetch("${pageContext.request.contextPath}/api/users", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(data)
    })
    .then(res => res.json())
    .then(result => {
        if (result.status === "success") {
            window.location.href = "${pageContext.request.contextPath}/user/summary"
                + "?firstName=" + encodeURIComponent(result.user.firstName)
                + "&lastName=" + encodeURIComponent(result.user.lastName)
                + "&username=" + encodeURIComponent(result.user.username)
                + "&contactNumber=" + encodeURIComponent(result.user.contactNumber);
        } else {
            document.getElementById("errorBanner").textContent = "Please fix the errors below.";
            document.getElementById("errorBanner").style.display = "block";
            for (const [field, message] of Object.entries(result.errors)) {
                const errorDiv = document.getElementById(field + "-error");
                const input = document.getElementById(field);
                if (errorDiv) { errorDiv.textContent = message; errorDiv.style.display = "block"; }
                if (input) { input.classList.add("input-error"); }
            }
        }
    })
    .catch(() => {
        document.getElementById("errorBanner").textContent = "Unexpected error occurred.";
        document.getElementById("errorBanner").style.display = "block";
    });
});
</script>
</body>
</html>