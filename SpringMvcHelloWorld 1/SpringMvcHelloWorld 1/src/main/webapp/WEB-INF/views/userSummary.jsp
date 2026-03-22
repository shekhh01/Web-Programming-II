<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Registration Successful</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container mt-5 text-center">
    <h2>Registration Successful!</h2>
    <p>Here are your details:</p>
    <ul class="list-group w-50 mx-auto">
        <li class="list-group-item"><strong>Name:</strong> ${user.name}</li>
        <li class="list-group-item"><strong>Email:</strong> ${user.email}</li>
        <li class="list-group-item"><strong>Password:</strong> ${user.password}</li>
    </ul>
    <a href="hello" class="btn btn-primary mt-3">Back to Home</a>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>