<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Elegant Interior Designs</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

/* Reset */
*{
margin:0;
padding:0;
box-sizing:border-box;
}

/* Body */
body{
font-family:'Inter',sans-serif;
line-height:1.6;
background:linear-gradient(90deg,#F5F2EC,#E8E1D8);
color:#2E2E2E;
min-height:100vh;
}

/* Buttons */
.btn-primary{
background:linear-gradient(90deg,#B07A2A,#C8923A);
color:#fff;
border:none;
padding:12px 25px;
border-radius:6px;
transition:0.3s;
}

.btn-primary:hover{
background:linear-gradient(90deg,#C8923A,#B07A2A);
color:#fff;
}

.btn-secondary{
background:linear-gradient(90deg,#1F3D36,#163029);
color:#fff;
border:none;
padding:12px 25px;
border-radius:6px;
transition:0.3s;
}

.btn-secondary:hover{
opacity:0.85;
}

/* Navbar */
.navbar-nav .nav-link{
font-weight:500;
color:#fff;
transition:0.3s;
}

.navbar-nav .nav-link:hover{
color:#C8923A;
}

/* Intro */
.intro{
padding:80px 0;
}

.intro h1{
font-family:'Merriweather',serif;
font-size:40px;
margin-bottom:15px;
color:#163029;
}

.intro p{
font-size:1.1rem;
color:#6B6B6B;
}

.main-img{
width:70%;
max-width:350px;
height:auto;
border-radius:14px;
box-shadow:0 15px 40px rgba(0,0,0,0.15);
}

/* Cards */
.card-img-top{
height:250px;
object-fit:cover;
border-radius:10px;
}

.hover-scale{
transition:all 0.3s ease;
}

.hover-scale:hover{
transform:translateY(-8px);
box-shadow:0 12px 25px rgba(0,0,0,0.2);
}

/* Special Offer */
.special-offer{
padding:50px 0;
text-align:left;
background:linear-gradient(90deg,#163029,#1F3D36);
color:#fff;
border-radius:12px;
margin:40px 0;
}

.special-offer h2{
font-family:'Merriweather',serif;
margin-bottom:10px;
}

.special-offer p{
margin-bottom:20px;
}

/* Gallery */
.gallery-section{
padding:70px 0;
text-align:center;
}

.gallery-section h2{
font-family:'Merriweather',serif;
margin-bottom:10px;
color:#163029;
}

.gallery-card{
background:linear-gradient(90deg,#D8CFC3,#C7B8A3);
border-radius:14px;
overflow:hidden;
text-decoration:none;
color:#2E2E2E;
transition:all 0.4s ease;
}

.gallery-card img{
width:100%;
height:220px;
object-fit:cover;
border-radius:10px;
transition:transform 0.3s;
}

.gallery-card span{
display:block;
padding:14px;
font-weight:600;
}

.gallery-card:hover img{
transform:scale(1.05);
}

.gallery-card:hover{
transform:translateY(-8px);
box-shadow:0 12px 25px rgba(0,0,0,0.15);
}

/* Footer */
.footer-custom{
width:100%;
padding:40px 0;
background:linear-gradient(90deg,#163029,#1F3D36);
color:white;
display:flex;
justify-content:center;
align-items:center;
flex-direction:column;
text-align:center;
}

.footer-custom a{
color:white;
text-decoration:none;
margin:0 8px;
transition:0.3s;
}

.footer-custom a:hover{
color:#C8923A;
}

.footer-content{
max-width:1200px;
width:90%;
}

/* Responsive */
@media(max-width:760px){

.intro h1{
font-size:32px;
}

.gallery-card img{
height:200px;
}

}

@media(max-width:480px){

.intro h1{
font-size:28px;
}

.gallery-card img{
height:180px;
}

}

</style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark" style="background:linear-gradient(90deg,#163029,#1F3D36);">
<div class="container">

<a class="navbar-brand" href="#">Elegant Interior Designs</a>

<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
<span class="navbar-toggler-icon"></span>
</button>

<div class="collapse navbar-collapse justify-content-end" id="navbarNav">

<ul class="navbar-nav">

<li class="nav-item">
<a class="nav-link" href="#home">Home</a>
</li>

<li class="nav-item">
<a class="nav-link" href="#gallery">Gallery</a>
</li>

<li class="nav-item">
<a class="nav-link" href="#">Services</a>
</li>

<li class="nav-item">
<a class="nav-link" href="#">About</a>
</li>

<li class="nav-item">
<a class="nav-link" href="#">Contact</a>
</li>

</ul>
</div>
</div>
</nav>

<!-- Header -->
<section class="intro" id="home">

<div class="container">

<div class="row align-items-center">

<div class="col-md-6">
<h1>Designing Comfort with Elegance</h1>
<p>We design interiors that blend beauty, comfort, and functionality.</p>

<a href="#gallery" class="btn btn-primary">Explore Gallery</a>

</div>

<div class="col-md-6 text-center">

<img src="https://i.pinimg.com/1200x/2b/76/cc/2b76cc89c6c9553288e83f48495a5357.jpg" class="img-fluid rounded main-img">

</div>

</div>
</div>
</section>

<!-- Portfolio -->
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

</div>
</div>
</section>

<!-- Special Offer -->
<section class="py-5 text-center text-white" style="background:linear-gradient(90deg,#163029,#1F3D36);">

<div class="container">

<h2>Special Offer</h2>

<p>Book a consultation today and get a 10% discount on your first interior design project!</p>

</div>

</section>

<!-- Gallery -->
<section class="gallery-section" id="gallery">

<div class="container">

<h2 class="text-center mb-4">Our Gallery</h2>

<div class="row g-4 justify-content-center">

<div class="col-md-4">
<a href="#" class="gallery-card d-block">
<img src="https://i.pinimg.com/1200x/a0/02/b9/a002b9349faec6d10e48e708e095d723.jpg">
<span>Living Room</span>
</a>
</div>

<div class="col-md-4">
<a href="#" class="gallery-card d-block">
<img src="https://i.pinimg.com/736x/88/5d/5d/885d5dc1817d96738d860b9b6849d8cf.jpg">
<span>Bedroom</span>
</a>
</div>

<div class="col-md-4">
<a href="#" class="gallery-card d-block">
<img src="https://i.pinimg.com/736x/92/7c/77/927c779f4697ec50b9e847233958603d.jpg">
<span>Office</span>
</a>
</div>

</div>
</div>
</section>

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

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>