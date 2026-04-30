<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.dto.BookingDTO" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Booking Success | Elegant Interior</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <style>
        :root {
            --primary: #2c3e50;
            --secondary: #27ae60;
            --accent: #f1c40f;
            --glass: rgba(255, 255, 255, 0.9);
        }

        body {
            font-family: 'Outfit', sans-serif;
            background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .success-card {
            background: var(--glass);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
            padding: 40px;
            max-width: 700px;
            width: 90%;
            border: 1px solid rgba(255,255,255,0.2);
            animation: fadeIn 0.8s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .success-icon {
            font-size: 60px;
            color: var(--secondary);
            margin-bottom: 20px;
        }

        .summary-box {
            background: #fff;
            border-radius: 15px;
            padding: 25px;
            text-align: left;
            margin: 25px 0;
            border-left: 5px solid var(--secondary);
        }

        .booking-img {
            width: 100%;
            max-width: 400px;
            height: 250px;
            object-fit: cover;
            border-radius: 15px;
            margin-top: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            border: 3px solid #fff;
        }

        .action-btn {
            padding: 12px 25px;
            border-radius: 12px;
            font-weight: 600;
            transition: all 0.3s;
            margin: 5px;
            text-decoration: none;
            display: inline-block;
        }

        .btn-new { background: var(--secondary); color: white; }
        .btn-new:hover { background: #219150; transform: translateY(-2px); color: white;}

        .btn-home { background: var(--primary); color: white; }
        .btn-home:hover { background: #1a252f; transform: translateY(-2px); color: white;}

        .btn-logout { background: #e74c3c; color: white; }
        .btn-logout:hover { background: #c0392b; transform: translateY(-2px); color: white;}

        .badge-id {
            background: #e9ecef;
            color: #495057;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.9rem;
        }
    </style>
</head>

<body>

<div class="success-card text-center">

    <div class="success-icon">
        <i class="fas fa-check-circle"></i>
    </div>

    <h1 class="fw-bold text-dark">Booking Confirmed!</h1>
    <p class="text-muted">Thank you for choosing Elegant Interior Design. We have received your request.</p>

    <%
        BookingDTO booking = (BookingDTO) session.getAttribute("latestBooking");
        if (booking != null) {
    %>
        <div class="summary-box">
            <h5 class="fw-bold mb-4 d-flex justify-content-between align-items-center">
                <span><i class="fas fa-file-invoice me-2"></i> Booking Summary</span>
                <span class="badge-id">ID: #<%= System.currentTimeMillis() % 100000 %></span>
            </h5>
            
            <div class="row g-3">
                <div class="col-md-6">
                    <small class="text-uppercase text-muted fw-bold d-block">Client Name</small>
                    <span><%= booking.getName() %></span>
                </div>
                <div class="col-md-6">
                    <small class="text-uppercase text-muted fw-bold d-block">Contact Email</small>
                    <span><%= booking.getEmail() %></span>
                </div>
                <div class="col-12">
                    <small class="text-uppercase text-muted fw-bold d-block">Project Details</small>
                    <p class="mb-0"><%= booking.getDetails() %></p>
                </div>
            </div>

            <% if (booking.getImagePath() != null) { %>
                <div class="mt-4 text-center">
                    <small class="text-uppercase text-muted fw-bold d-block mb-2 text-start">Reference Design</small>
                    <img src="${pageContext.request.contextPath}/uploads/<%= booking.getImagePath() %>"
                         class="booking-img" alt="Design Reference">
                </div>
            <% } %>
        </div>
    <% } %>

    <div class="mt-4">
        <a href="${pageContext.request.contextPath}/booking" class="action-btn btn-new">
            <i class="fas fa-plus me-1"></i> New Booking
        </a>
        <a href="${pageContext.request.contextPath}/index" class="action-btn btn-home">
            <i class="fas fa-home me-1"></i> Home
        </a>
        <a href="${pageContext.request.contextPath}/logout" class="action-btn btn-logout">
            <i class="fas fa-sign-out-alt me-1"></i> Logout
        </a>
    </div>

    <p class="mt-4 text-muted small">
        Need help? Contact us at support@elegantinterior.com
    </p>

</div>

</body>
</html>