<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Event Management</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

  <style>
    /* Make logo bigger without affecting navbar height */
.logo-img {
  height: 40px;   /* increase logo size */
  width: auto;    /* keep aspect ratio */
  object-fit: contain;
  margin-top: -10px;  /* adjust vertically so navbar height stays same */
  margin-bottom: -10px;
}

/* Show dropdown on hover */
.dropdown:hover .dropdown-menu {
  display: block;
  margin-top: 0; /* aligns dropdown */
}


    /* Hero Section */
    .hero {
  position: relative;
  height: 90vh;
  display: flex;
  align-items: center;
  justify-content: center;
  text-align: center;
  color: white;
  overflow: hidden;
}

.bg-video {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  object-fit: cover; /* makes video cover fully */
  z-index: -2;
}

.video-overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0,0,0,0.6); /* same dark overlay */
  z-index: -1;
}

.hero-content {
  position: relative;
  z-index: 1; /* keeps text above video */
}

    .services .card {
      border: none;
      transition: transform 0.3s;
    }
    .services .card:hover {
      transform: translateY(-10px);
    }
    /* Show dropdown on hover */
.nav-item.dropdown:hover .dropdown-menu {
  display: block;
}

    .exp-number {
  font-size: 80px;      /* Big size for 40+ */
  font-weight: 900;
  color: #fff;          /* change as per bg */

}

.exp-text {
  font-size: 20px;      /* smaller size for Years of Experience */
  color: #ddd;
  margin-top: -15px;    /* bring closer to number */
}

.exp-desc {
  font-size: 18px;
  line-height: 1.8;
  color: #ccc;
}

    .custom-card {
  border: none;
  border-radius: 15px;
  box-shadow: 0 4px 15px rgba(0,0,0,0.1);
  overflow: hidden;
  transition: transform 0.3s ease;
}
.custom-card:hover {
  transform: translateY(-8px);
}
.custom-card img {
  height: 250px;       /* fix image height */
  object-fit: cover;   /* crop nicely */
}
.custom-card .card-body {
  background: #fff;
  padding: 15px;
}
.custom-card h5 {
  margin: 0;
  font-weight: 600;
}
.experience-section {
  background-color: #111;   /* Black bg */
  color: #fff;              /* White text */
}
 .client-img {
  width: auto;
  height: auto;
  border-radius: 50%;
  border: 3px solid #fff;      /* white border */
  box-shadow: 0 4px 15px rgba(0,0,0,0.3);  /* soft shadow */
  object-fit: cover;
}

.carousel-item img {
  width: 180px;     /* bigger size */
  height: 180px;
  object-fit: cover;
  border: 4px solid #eee;
}
.carousel-item p {
  color: #444;
  line-height: 1.6;
}
.carousel-indicators [data-bs-target] {
  background-color: #000; /* dots color */
}

  .footer {
  background: #000;  /* black background */
}
.footer h5 {
  font-size: 16px;
  margin-bottom: 15px;
}
.footer .footer-link {
  color: #bbb;
  text-decoration: none;
  display: block;
  margin-bottom: 8px;
  transition: color 0.3s ease;
}
.footer .footer-link:hover {
  color: #fff;  /* hover turns white */
}

  </style>
</head>
<body>
   <nav class="navbar navbar-expand-lg bg-light shadow-sm">
  <div class="container-fluid">
       <a class="navbar-brand fw-bold d-flex align-items-center" href="#">
  <img src="images/logo-ep.jpg" alt="Logo" class="logo-img me-2">
  EventPlus
   </a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
      <ul class="navbar-nav">
        <li class="nav-item"><a class="nav-link  active" href="Adminindex.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="aboutus.jsp">About Us</a></li>
         <li class="nav-item dropdown">
           <a class="nav-link" href="#" id="servicesDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
           Services
           </a>
          <ul class="dropdown-menu" aria-labelledby="servicesDropdown">
            <li><a class="dropdown-item" href="WeddingDecor.html">Wedding Decor</a></li>
            <li><a class="dropdown-item" href="WeddingManagement.html">Wedding Management</a></li>
            <li><a class="dropdown-item" href="ConferenceManagement.html">Conference Management</a></li>
              <li><a class="dropdown-item" href="ProductLaunch.html">Product Launch</a></li>
            <li><a class="dropdown-item" href="AwardCeremonies.html">Award Ceremonies</a></li>
           <!-- <li><a class="dropdown-item" href="services.html#mice">MICE</a></li> -->
            <li><a class="dropdown-item" href="VirtualEvent.html">Virtual Event</a></li>
            <li><a class="dropdown-item" href="Exhibition.html">Exhibition & Trade Fair</a></li>
            <li><a class="dropdown-item" href="UserDashboard.jsp">Artist Management</a></li>
          </ul>
        </li>
        <li class="nav-item"><a class="nav-link" href="UserDashboard.jsp">Bookings</a></li>
        <li class="nav-item"><a class="nav-link" href="Contact.html">Contact Us</a></li>
         <li class="nav-item"><a class="nav-link" href="Dashboard.jsp">User Bookings</a></li>
      </ul>
    </div>

<!-- Account Dropdown -->
<div class="dropdown ms-auto">
  <a href="#"
     class="d-flex align-items-center text-decoration-none dropdown-toggle"
     id="accountDropdown"
     data-bs-toggle="dropdown"
     aria-expanded="false">
    <i class="bi bi-person-circle fs-4"></i>
  </a>
  <ul class="dropdown-menu dropdown-menu-end">
    <% if (session.getAttribute("userEmail") == null) { %>
        <!-- If not logged in -->
        <li><a class="dropdown-item" href="login.html">Login</a></li>
    <% } else { %>
        <!-- If logged in -->
        <li>
          <a class="dropdown-item" href="#" data-bs-toggle="modal" data-bs-target="#logoutModal">Logout</a>
        </li>
    <% } %>
  </ul>
</div>

<!-- Logout Confirmation Modal -->
<div class="modal fade" id="logoutModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content p-4 text-center">
      <h4 class="mb-3">Confirm Logout</h4>
      <p class="mb-4">Are you sure you want to log out?</p>
      <div class="d-flex justify-content-center gap-3">
        <button class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
        <form action="Logout" method="post">
          <button type="submit" class="btn btn-danger">Yes, Logout</button>
        </form>
      </div>
    </div>
  </div>
</div>

  </div>
</nav>


<!-- Hero Section with Video Background -->
<section class="hero d-flex">
  <video autoplay muted loop playsinline class="bg-video">
    <source src="images/home.mp4" type="video/mp4">
  </video>

  <div class="video-overlay"></div>

  <div class="hero-content container">
    <h1 class="display-4 fw-bold">India’s Leading Event & Wedding Management Company</h1>
    <p class="lead">Creating unforgettable experiences with passion and creativity.</p>
    <a href="#" class="btn btn-primary btn-lg mt-3">Request Quote</a>
  </div>
</section>


  <!-- About Section -->
<section class="experience-section py-5">
  <div class="container">
    <div class="row align-items-center">
      
      <!-- Left Side Text -->
      <div class="col-md-6 text-start">
        <p class="exp-desc">
          Providing experiences that you cherish lifelong. <br>
          Impact full & transformational events that <br>
          turn success into reality.
        </p>
      </div>
      
      <!-- Right Side Numbers -->
      <div class="col-md-6 text-end">
        <h2 class="exp-number">40+</h2>
        <p class="exp-text">Years of Experience</p>
      </div>

    </div>
  </div>
</section>

 <div class="text-center my-4">
  <h1 class="fw-bold display-5" style="color:#e4405f; letter-spacing:2px;">
   <span style="color: black;">Our</span>
    <span style="color: #e4405f;">Events</span>
  </h1>
</div>

  <!-- Services Section -->
  <section class="container py-5">
  <div class="row g-4">
    <!-- Card 1 -->
    <div class="col-md-3 col-sm-6">
      <div class="card custom-card h-100 text-center">
        <img src="images/wedding_decor.webp" class="card-img-top" alt="Wedding Decor">
        <div class="card-body">
          <h5 class="card-title">
            <a href="WeddingDecor.html" style="text-decoration: none; color: #333;">Wedding Decor</a>
            </h5>
        </div>
      </div>
    </div>

    <!-- Card 2 -->
    <div class="col-md-3 col-sm-6">
      <div class="card custom-card h-100 text-center">
        <img src="images/wedding_management.jpg" class="card-img-top" alt="Wedding Management">
        <div class="card-body">
          <h5 class="card-title">
            <a href="WeddingManagement.html" style="text-decoration: none; color: #333;">Wedding Management </a>
          </h5>
        </div>
      </div>
    </div>

    <!-- Card 3 -->
    <div class="col-md-3 col-sm-6">
      <div class="card custom-card h-100 text-center">
        <img src="images/conference_management.jpg" class="card-img-top" alt="Conference Management">
        <div class="card-body">
          <h5 class="card-title">
            <a href="ConferenceManagement.html" style="text-decoration: none; color: #333;">Conference Management</a></h5>
        </div>
      </div>
    </div>

    <!-- Card 4 -->
    <div class="col-md-3 col-sm-6">
      <div class="card custom-card h-100 text-center">
        <img src="images/product.webp" class="card-img-top" alt="Product Launch">
        <div class="card-body">
          <h5 class="card-title">
            <a href="ProductLaunch.html"style="text-decoration: none; color: #333;">Product Launch</a>
          </h5>
        </div>
      </div>
    </div>

       <!-- Card 5 -->
    <div class="col-md-3 col-sm-6">
      <div class="card custom-card h-100 text-center">
        <img src="images/award_ceremony.jpg" class="card-img-top" alt="Conference Management">
        <div class="card-body">
          <h5 class="card-title">
            <a href="AwardCeremonies.html" style="text-decoration: none; color: #333;"> Award Ceremonies</a>
          </h5>
        </div>
      </div>
    </div>
    
       <!-- Card 6 -->
    <div class="col-md-3 col-sm-6">
      <div class="card custom-card h-100 text-center">
        <img src="images/virtual_event.jpg" class="card-img-top" alt="Conference Management">
        <div class="card-body">
          <h5 class="card-title">
            <a href="VirtualEvent.html" style="text-decoration: none; color: #333;"> Virtual Event</a>
          </a></h5>
        </div>
      </div>
    </div>
     
       <!-- Card 7 -->
    <div class="col-md-3 col-sm-6">
      <div class="card custom-card h-100 text-center">
        <img src="images/trade_fair.jpeg" class="card-img-top" alt="Conference Management">
        <div class="card-body">
          <h5 class="card-title">
            <a href="Exhibition.html" style="text-decoration: none; color: #333;"> Exhibition & Trade Fair</a>
          </h5>
        </div>
      </div>
    </div>

       <!-- Card 8 -->
    <div class="col-md-3 col-sm-6">
      <div class="card custom-card h-100 text-center">
        <img src="images/artist_management.webp" class="card-img-top" alt="Conference Management">
        <div class="card-body">
          <h5 class="card-title">
            <a href="ArtistManagement.html" style="text-decoration: none; color: #333;"> Artist Management</a></h5>
        </div>
      </div>
    </div>

  </div>
</section>

<!-- YouTube Video Section -->
<section class="py-5 bg-dark text-center text-light">
  <div class="container">
    <h2 class="fw-bold mb-4">Watch Our Work</h2>
    
    <!-- Centered, smaller video -->
    <div class="row justify-content-center">
      <div class="col-md-8 col-lg-6"> 
        <div class="ratio ratio-16x9">
    <iframe width="560" height="315" src="https://www.youtube.com/embed/wukj5O5m5m0?si=SZd-HgOYPybYtSRS" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>

        </div>
      </div>
    </div>

  </div>
</section>

     <!-- Customer Review Section -->
<section class="py-5 bg-light">
  <div class="container">
    <h2 class="fw-bold text-center mb-4">What Our Clients Say</h2>

    <div id="reviewCarousel" class="carousel slide" data-bs-ride="carousel" data-bs-interval="4000">
      <div class="carousel-inner">

        <!-- Review 1 -->
        <div class="carousel-item active">
          <div class="row align-items-center">
            
            <!-- Left Side (Image + Info) -->
            <div class="col-md-4 text-center text-md-start">
              <img src="images/c1.jpg" class="rounded-circle mb-3" width="120" height="120" alt="Client 1">
              <h5 class="fw-bold">William Thomas</h5>
              <small class="text-muted">Customer</small>
            </div>

            <!-- Right Side (Review Text) -->
            <div class="col-md-8">
              <p class="fs-5 fst-italic">
                "MICE (Meetings, Incentives, Conferences, and Exhibitions) were expertly handled by EventPlus. 
                Delighted with the comprehensive solutions they provided, making our corporate events a success."
              </p>
            </div>

          </div>
        </div>

        <!-- Review 2 -->
        <div class="carousel-item">
          <div class="row align-items-center">

            <!-- Left -->
            <div class="col-md-4 text-center text-md-start">
              <img src="images/c3.jpg" class="rounded-circle mb-3" width="120" height="120" alt="Client 2">
              <h5 class="fw-bold">Rohit Sharma</h5>
              <small class="text-muted">Business Owner</small>
            </div>

            <!-- Right -->
            <div class="col-md-8">
              <p class="fs-5 fst-italic">
                "EventPlus made our wedding day magical! From decor to management, everything was perfect and stress-free."
              </p>
            </div>

          </div>
        </div>

        <!-- Review 3 -->
        <div class="carousel-item">
          <div class="row align-items-center">

            <!-- Left -->
            <div class="col-md-4 text-center text-md-start">
              <img src="images/c2.jpg" class="rounded-circle mb-3" width="120" height="120" alt="Client 3">
              <h5 class="fw-bold">Sneha Patel</h5>
              <small class="text-muted">Event Planner</small>
            </div>

            <!-- Right -->
            <div class="col-md-8">
              <p class="fs-5 fst-italic">
                "Professional, creative, and reliable! Highly recommend EventPlus for conferences and exhibitions."
              </p>
            </div>

          </div>
        </div>

      </div>

      <!-- Dots (Indicators) -->
      <div class="carousel-indicators mt-4">
        <button type="button" data-bs-target="#reviewCarousel" data-bs-slide-to="0" class="active"></button>
        <button type="button" data-bs-target="#reviewCarousel" data-bs-slide-to="1"></button>
        <button type="button" data-bs-target="#reviewCarousel" data-bs-slide-to="2"></button>
      </div>
    </div>
  </div>
</section>


   
  <!-- Footer -->
  <footer class="footer bg-dark text-light pt-5 pb-3">  <div class="container">
    <div class="row">
      
      <!-- Services Column 1 -->
      <div class="col-md-3 col-sm-6 mb-4">
        <h5 class="fw-bold mb-3">Services</h5>
        <ul class="list-unstyled">
          <li><a href="WeddingDecor.html" style="text-decoration: none;" class="footer-link">Wedding Decor</a></li>
          <li><a href="WeddingManagement.html" style="text-decoration: none;" class="footer-link">Wedding Management</a></li>
          <li><a href="Conferencemanagement.html" style="text-decoration: none;" class="footer-link">Conference Management</a></li>
          <li><a href="ProductLaunch.html" style="text-decoration: none;" class="footer-link">Product Launch</a></li>
          <li><a href="AwardCeremonies.html" style="text-decoration: none;" class="footer-link">Award Ceremonies</a></li>
        </ul>
      </div>

      <!-- Services Column 2 -->
      <div class="col-md-3 col-sm-6 mb-4">
        <h5 class="fw-bold mb-3">Services</h5>
        <ul class="list-unstyled">
          <li><a href="VirtualEvent.html" style="text-decoration: none;" class="footer-link">Virtual Event</a></li>
          <li><a href="Exhibition.html" style="text-decoration: none;" class="footer-link">Exhibition & Trade Fair</a></li>
          <li><a href="ArtistManagement.html" style="text-decoration: none;" class="footer-link">Artist Management</a></li>
        </ul>
      </div>

      <!-- Pages Column -->
      <div class="col-md-3 col-sm-6 mb-4">
        <h5 class="fw-bold mb-3">Pages</h5>
        <ul class="list-unstyled">
          <li><a href="aboutus.html" style="text-decoration: none;" class="footer-link">About</a></li>
          <li><a href="UserDasnboard.jsp" style="text-decoration: none;" class="footer-link">Bookings</a></li>
          <li><a href="Contact.jsp" style="text-decoration: none;"class="footer-link">Contact</a></li>
        </ul>
      </div>

      <!-- Company Column -->
      <div class="col-md-3 col-sm-6 mb-4">
        <h5 class="fw-bold mb-3">Company</h5>
        <ul class="list-unstyled">
          <li><a href="treamsandconditions.html" style="text-decoration: none;"class="footer-link">Terms & Conditions</a></li>
          <li><a href="privacypolicy.html" style="text-decoration: none;"class="footer-link">Privacy Policy</a></li>
        </ul>
      </div>
      
    </div>
  </div>
</footer>


  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
<script>
document.addEventListener("DOMContentLoaded", function () {
  const logoutLink = document.getElementById("logoutLink");

  if (localStorage.getItem("loggedIn") === "true") {
    logoutLink.classList.remove("d-none");
  }

  logoutLink.addEventListener("click", function () {
    localStorage.removeItem("loggedIn");
    window.location.href = "index.html";
  });
});
</script>
<script>
document.addEventListener("DOMContentLoaded", function () {
  const loginLink = document.getElementById("loginLink");
  const logoutLink = document.getElementById("logoutLink");

  // Check login status (from localStorage)
  if (localStorage.getItem("loggedIn") === "true") {
    loginLink.classList.add("d-none");      // hide Login
    logoutLink.classList.remove("d-none");  // show Logout
  } else {
    loginLink.classList.remove("d-none");   // show Login
    logoutLink.classList.add("d-none");     // hide Logout
  }

  // Logout clicked
  logoutLink.addEventListener("click", function () {
    localStorage.removeItem("loggedIn");  // clear flag
    // Optionally call servlet: window.location.href = "Logout";
    window.location.reload(); // reload to update menu
  });
});
</script>




</body>
</html>
    