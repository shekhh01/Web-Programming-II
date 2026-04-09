
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Elegant Interior Designs</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Custom CSS -->
<link rel="stylesheet" href="css/style.css">


</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark" style="background: linear-gradient(90deg,#163029,#1F3D36);">
  <div class="container">

    <a class="navbar-brand" href="#">Elegant Interior Designs</a>

    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
      <ul class="navbar-nav"> 
        <li class="nav-item"><a class="nav-link" href="#home">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="#gallery">Gallery</a></li>

        <!-- Services dropdown -->
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">Services</a>
          <ul class="dropdown-menu">
            <li><a class="dropdown-item" href="booking.html">Booking</a></li>
            <li><a class="dropdown-item" href="consultation.html">Consultation</a></li>
          </ul>
        </li>

        <li class="nav-item"><a class="nav-link" href="about.html">About</a></li>
        <li class="nav-item"><a class="nav-link" href="contact.html">Contact</a></li>

        <!-- Login link -->
        <li class="nav-item"><a class="nav-link" href="login.html">Login</a></li>

        <!-- Register triggers modal -->
        <li class="nav-item">
          <a class="nav-link" href="${pageContext.request.contextPath}/user-register" data-bs-toggle="modal" data-bs-target="#registerModal">Register</a>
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
        <img src="https://i.pinimg.com/1200x/2b/76/cc/2b76cc89c6c9553288e83f48495a5357.jpg" class="img-fluid rounded" alt="Elegant Interior">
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
          <img src="https://i.pinimg.com/736x/33/21/63/332163e9b3f2ed5100a47c89daa60ee4.jpg" class="card-img-top" alt="Portfolio 1">
        </div>
      </div>
      <div class="col-md-4">
        <div class="card hover-scale">
          <img src="https://i.pinimg.com/736x/8e/8d/88/8e8d88df56adebd882d22b54f8203bd4.jpg" class="card-img-top" alt="Portfolio 2">
        </div>
      </div>
      <div class="col-md-4">
        <div class="card hover-scale">
          <img src="https://i.pinimg.com/1200x/9c/f2/40/9cf2400e1279a93a8ab14b3231262d26.jpg" class="card-img-top" alt="Portfolio 3">
        </div>
      </div>
      <div class="col-md-4">
        <div class="card hover-scale">
          <img src="https://i.pinimg.com/1200x/96/16/22/961622b4ddb7359bd76bb145c3e692f1.jpg" class="card-img-top" alt="Portfolio 4">
        </div>
      </div>
      <div class="col-md-4">
        <div class="card hover-scale">
          <img src="https://i.pinimg.com/1200x/17/2f/f8/172ff894cda2dab8cc11dbbb9a1f203f.jpg" class="card-img-top" alt="Portfolio 5">
        </div>
      </div>
      <div class="col-md-4">
        <div class="card hover-scale">
          <img src="https://i.pinimg.com/736x/fc/13/aa/fc13aa478665f9c16fd78c16bfee9748.jpg" class="card-img-top" alt="Portfolio 6">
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
        <a href="living-room.html" class="gallery-card d-block">
          <img src="https://i.pinimg.com/1200x/a0/02/b9/a002b9349faec6d10e48e708e095d723.jpg" class="img-fluid rounded" alt="Living Room">
          <span>Living Room</span>
        </a>
      </div>
      <div class="col-md-4">
        <a href="bedroom.html" class="gallery-card d-block">
          <img src="https://i.pinimg.com/736x/88/5d/5d/885d5dc1817d96738d860b9b6849d8cf.jpg" class="img-fluid rounded" alt="Bedroom">
          <span>Bedroom</span>
        </a>
      </div>
      <div class="col-md-4">
        <a href="office.html" class="gallery-card d-block">
          <img src="https://i.pinimg.com/736x/92/7c/77/927c779f4697ec50b9e847233958603d.jpg" class="img-fluid rounded" alt="Office">
          <span>Office</span>
        </a>
      </div>
      <div class="col-md-4">
        <a href="kitchen.html" class="gallery-card d-block">
          <img src="https://i.pinimg.com/1200x/3f/be/82/3fbe82b30daede2a754c9a5b1a2b6687.jpg" class="img-fluid rounded" alt="Kitchen">
          <span>Kitchen</span>
        </a>
      </div>
      <div class="col-md-4">
        <a href="dining.html" class="gallery-card d-block">
          <img src="https://i.pinimg.com/736x/05/e7/2b/05e72bdae23c4be7ca2544f97220f659.jpg" class="img-fluid rounded" alt="Dining">
          <span>Dining Area</span>
        </a>
      </div>
      <div class="col-md-4">
        <a href="lounge.html" class="gallery-card d-block">
          <img src="https://i.pinimg.com/1200x/4a/0e/33/4a0e333078f6a8a0e01b355128845db4.jpg" class="img-fluid rounded" alt="Lounge">
          <span>Lounge</span>
        </a>
      </div>
    </div>


<!-- Register Modal -->
 <!-- Navbar link -->
<li class="nav-item">
  <a class="nav-link" href="${pageContext.request.contextPath}/user-register" data-bs-toggle="modal" data-bs-target="#registerModal">Register</a>
</li>
<div class="modal fade" id="registerModal" tabindex="-1" aria-labelledby="registerModalLabel" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header" style="background: linear-gradient(90deg,#163029,#1F3D36); color:white;">
        <h5 class="modal-title" id="registerModalLabel">User Registration</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        <form action="UserRegister" method="post" modelAttribute="user">
          <div class="mb-3">
            <label for="name" class="form-label">Name</label>
            <input type="text" class="form-control" id="name" name="name" required>
          </div>
          <div class="mb-3">
            <label for="email" class="form-label">Email</label>
            <input type="email" class="form-control" id="email" name="email" required>
          </div>
          <div class="mb-3">
            <label for="password" class="form-label">Password</label>
            <input type="password" class="form-control" id="password" name="password" required>
          </div>
          <div class="text-center">
            <button type="submit" class="btn btn-primary">Register</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</div>

<!-- Footer -->
<footer class="footer-custom">
<div class="footer-content container">
    <div class="row">
        <div class="col-md-6">
            <h5>Quick Links</h5>
            <ul class="list-unstyled">
                <li><a href="#">About Us</a></li>
                <li><a href="#">Contact</a></li>
            </ul>
        </div>
        <div class="col-md-6">
            <h5>Customer Services</h5>
            <ul class="list-unstyled">
                <li><a href="#">Booking</a></li>
                <li><a href="#">Consultation</a></li>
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