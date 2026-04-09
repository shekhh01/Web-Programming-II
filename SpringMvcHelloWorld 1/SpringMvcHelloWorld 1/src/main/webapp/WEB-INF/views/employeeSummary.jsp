<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Registration Summary</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Roboto', sans-serif;
            background: #f0f2f5;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .card {
            background: #fff;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
            text-align: center;
            max-width: 400px;
            width: 100%;
            animation: fadeIn 0.8s ease;
        }

        h1 {
            color: #4caf50;
            margin-bottom: 20px;
            font-size: 24px;
        }

        .employee-info {
            text-align: left;
            margin: 20px 0;
        }

        .employee-info p {
            margin: 10px 0;
            font-size: 16px;
        }

        .employee-info span {
            font-weight: 700;
            color: #333;
        }

        .btn {
            display: inline-block;
            background: #4caf50;
            color: #fff;
            text-decoration: none;
            padding: 12px 25px;
            border-radius: 6px;
            transition: background 0.3s;
            font-size: 16px;
        }

        .btn:hover {
            background: #43a047;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>
    <div class="card">
        <h1>Employee Registered Successfully!</h1>

        <div class="employee-info">
            <p><span>Name:</span> ${employee.name}</p>
            <p><span>Email:</span> ${employee.email}</p>
            <p><span>Contact Number:</span> ${employee.contactNumber}</p>
            <p><span>Position:</span> ${employee.position}</p>
        </div>

        <a class="btn" href="${pageContext.request.contextPath}/userform">Register Another Employee</a>
    </div>
</body>
</html>