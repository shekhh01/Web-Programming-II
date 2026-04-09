<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Successful - Maybelline</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        .navbar { background: linear-gradient(135deg, #8d6e63 0%, #6d4c41 100%); }
        .btn-pink { background: #8d6e63; color: white; border: none; }
        .btn-pink:hover { background: #6d4c41; color: white; }
        body { background-color: #f8f5f2; }
        th { color: #6d4c41; width: 40%; }
    </style>
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold fs-3" href="${pageContext.request.contextPath}/home">✨ Maybelline</a>
        <button class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#nav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse justify-content-end" id="nav">
            <ul class="navbar-nav align-items-lg-center gap-2">
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/home">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/register">Register</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- SUMMARY SECTION -->
<section class="py-5">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card border-0 shadow-sm p-4">
                    <div class="text-center mb-4">
                        <i class="bi bi-check-circle-fill fs-1" style="color:#8d6e63;"></i>
                        <h2 class="fw-bold mt-2" style="color:#6d4c41;">Registration Successful!</h2>
                    </div>
                    <table class="table table-borderless">
                        <tr>
                            <th>First Name</th>
                            <td>${firstName}</td>
                        </tr>
                        <tr>
                            <th>Last Name</th>
                            <td>${lastName}</td>
                        </tr>
                        <tr>
                            <th>Username</th>
                            <td>${username}</td>
                        </tr>
                        <tr>
                            <th>Contact Number</th>
                            <td>${contactNumber}</td>
                        </tr>
                    </table>
                    <div class="d-grid mt-3">
                        <a href="${pageContext.request.contextPath}/home" class="btn btn-pink btn-lg">Back to Home</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- FOOTER -->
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
</body>
</html>