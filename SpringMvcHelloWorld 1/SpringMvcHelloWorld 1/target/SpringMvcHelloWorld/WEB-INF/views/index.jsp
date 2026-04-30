<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Elegant Interior Designs</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Custom CSS -->
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark" style="background: linear-gradient(90deg,#163029,#1F3D36);">
    <div class="container">

        <a class="navbar-brand" href="${pageContext.request.contextPath}/index">
            Elegant Interior Designs
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <ul class="navbar-nav">

                <li class="nav-item">
                    <a class="nav-link" href="#footer">About</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="#">Service</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/booking">Booking</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/consultation">Consultation</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/login">Login</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/register">Register</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="#footer">Contact</a>
                </li>

            </ul>
        </div>

    </div>
</nav>

<!-- Header Section -->
<section class="intro py-5" id="home">
    <div class="container">
        <div class="row align-items-center">

            <div class="col-md-6">
                <h1>Designing Comfort with Elegance</h1>
                <p>We design interiors that blend beauty, comfort, and functionality.</p>
                <a href="#gallery" class="btn btn-primary">Explore Gallery</a>
            </div>

            <div class="col-md-6 text-center">
                <img src="https://i.pinimg.com/1200x/2b/76/cc/2b76cc89c6c9553288e83f48495a5357.jpg"
                     class="img-fluid rounded"
                     alt="Elegant Interior">
            </div>

        </div>
    </div>
</section>

<!-- Portfolio Section -->

<section class="portfolio py-5">
    <div class="container">

        <h2 class="text-center mb-4">Our Portfolio</h2>

        <div class="row g-4">

            <div class="col-md-4">
                <div class="card hover-scale">
                    <img src="https://i.pinimg.com/736x/33/21/63/332163e9b3f2ed5100a47c89daa60ee4.jpg" class="card-img-top">
                </div>
            </div>

            <div class="col-md-4">
                <div class="card hover-scale">
                    <img src="https://i.pinimg.com/736x/8e/8d/88/8e8d88df56adebd882d22b54f8203bd4.jpg" class="card-img-top">
                </div>
            </div>

            <div class="col-md-4">
                <div class="card hover-scale">
                    <img src="https://i.pinimg.com/1200x/9c/f2/40/9cf2400e1279a93a8ab14b3231262d26.jpg" class="card-img-top">
                </div>
            </div>

            <div class="col-md-4">
                <div class="card hover-scale">
                    <img src="https://i.pinimg.com/1200x/96/16/22/961622b4ddb7359bd76bb145c3e692f1.jpg" class="card-img-top">
                </div>
            </div>

            <div class="col-md-4">
                <div class="card hover-scale">
                    <img src="https://i.pinimg.com/1200x/17/2f/f8/172ff894cda2dab8cc11dbbb9a1f203f.jpg" class="card-img-top">
                </div>
            </div>

            <div class="col-md-4">
                <div class="card hover-scale">
                    <img src="https://i.pinimg.com/736x/fc/13/aa/fc13aa478665f9c16fd78c16bfee9748.jpg" class="card-img-top">
                </div>
            </div>

        </div>
    </div>
</section>

<!-- Special Offer -->
<section class="special-offer py-5 text-center text-white">
    <div class="container">
        <h2>Special Offer</h2>
        <p>Book a consultation today and get a 10% discount on your first interior design project!</p>
    </div>
</section>

<!-- Gallery Section -->

<section class="gallery-section py-5" id="gallery">
    <div class="container">

        <h2 class="text-center mb-4">Our Gallery</h2>

        <div class="row g-4 justify-content-center">

            <div class="col-md-4">
                <a href="${pageContext.request.contextPath}/living-room.html" class="gallery-card d-block">
                    <img src="https://i.pinimg.com/1200x/a0/02/b9/a002b9349faec6d10e48e708e095d723.jpg"
                         class="img-fluid rounded">
                    <span>Living Room</span>
                </a>
            </div>

            <div class="col-md-4">
                <a href="${pageContext.request.contextPath}/bedroom.html" class="gallery-card d-block">
                    <img src="https://i.pinimg.com/736x/88/5d/5d/885d5dc1817d96738d860b9b6849d8cf.jpg"
                         class="img-fluid rounded">
                    <span>Bedroom</span>
                </a>
            </div>

            <div class="col-md-4">
                <a href="${pageContext.request.contextPath}/office.html" class="gallery-card d-block">
                    <img src="https://i.pinimg.com/736x/92/7c/77/927c779f4697ec50b9e847233958603d.jpg"
                         class="img-fluid rounded">
                    <span>Office</span>
                </a>
            </div>

            <div class="col-md-4">
                <a href="${pageContext.request.contextPath}/kitchen.html" class="gallery-card d-block">
                    <img src="https://i.pinimg.com/1200x/3f/be/82/3fbe82b30daede2a754c9a5b1a2b6687.jpg"
                         class="img-fluid rounded">
                    <span>Kitchen</span>
                </a>
            </div>

            <div class="col-md-4">
                <a href="${pageContext.request.contextPath}/dining.html" class="gallery-card d-block">
                    <img src="https://i.pinimg.com/736x/05/e7/2b/05e72bdae23c4be7ca2544f97220f659.jpg"
                         class="img-fluid rounded">
                    <span>Dining Area</span>
                </a>
            </div>

            <div class="col-md-4">
                <a href="${pageContext.request.contextPath}/lounge.html" class="gallery-card d-block">
                    <img src="https://i.pinimg.com/1200x/4a/0e/33/4a0e333078f6a8a0e01b355128845db4.jpg"
                         class="img-fluid rounded">
                    <span>Lounge</span>
                </a>
            </div>

        </div>
    </div>
</section>


<footer class="footer-custom" id="footer">
    <div class="footer-content container">

        <div class="row">

            <div class="col-md-6">
                <h5>Quick Links</h5>
                <ul class="list-unstyled">
                    <li><a href="${pageContext.request.contextPath}/about.html">About Us</a></li>
                    <li><a href="${pageContext.request.contextPath}/contact.html">Contact</a></li>
                </ul>
            </div>

            <div class="col-md-6">
                <h5>Customer Services</h5>
                <ul class="list-unstyled">
                    <li><a href="${pageContext.request.contextPath}/booking">Booking</a></li>
                    <li><a href="${pageContext.request.contextPath}/consultation">Consultation</a></li>
                </ul>
            </div>

        </div>

        <div class="text-center mt-4">
            © 2026 Elegant Interior Designs by Heena Shekh
        </div>

    </div>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>