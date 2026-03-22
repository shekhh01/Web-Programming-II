<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Registration</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <!-- Navbar (optional, reuse your navbar here if needed) -->
    <nav class="navbar navbar-expand-lg navbar-dark" style="background:linear-gradient(90deg,#163029,#1F3D36);">
        <div class="container">
            <a class="navbar-brand" href="hello">Elegant Interior Designs</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                <ul class="navbar-nav">
                    <li class="nav-item"><a class="nav-link" href="hello">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="hello#gallery">Gallery</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Services</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">About</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Contact</a></li>
                    <li class="nav-item"><a class="nav-link" href="UserRegister">Register</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <h2 class="text-center mb-4">User Registration</h2>

        <!-- Spring Form -->
        <form:form method="post" action="UserRegister" modelAttribute="user">
            <div class="mb-3">
                <form:label path="name" cssClass="form-label">Name</form:label>
                <form:input path="name" cssClass="form-control" />
            </div>
            <div class="mb-3">
                <form:label path="email" cssClass="form-label">Email</form:label>
                <form:input path="email" type="email" cssClass="form-control" />
            </div>
            <div class="mb-3">
                <form:label path="password" cssClass="form-label">Password</form:label>
                <form:password path="password" cssClass="form-control" />
            </div>
            <div class="text-center">
                <button type="submit" class="btn btn-primary">Register</button>
            </div>
        </form:form>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>