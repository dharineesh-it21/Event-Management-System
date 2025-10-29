<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Event Plus - About Us</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

  <!-- AOS Animation CSS -->
<link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">

  <style>
    .logo-img {
  height: 40px;   /* increase logo size */
  width: auto;    /* keep aspect ratio */
  object-fit: contain;
  margin-top: -10px;  /* adjust vertically so navbar height stays same */
  margin-bottom: -10px;
}
    body {
      font-family: Arial, sans-serif;
    }
    .navbar {
      padding: 15px 0;
    }
    .custom-card img {
  height: 250px;         /* fixed height for uniform cards */
  object-fit: cover;     /* ensures the image covers without distortion */
  border-radius: 10px;   /* optional for rounded corners */
}

      .hero {
      background: url("images/aboutus.jpeg") no-repeat center center/cover;
      display: flex;
      align-items: center;
      justify-content: center;
      color: white;
      text-align: center;
      position: relative;
      min-height: 70vh; 
    }
    .hero::before {
      content: "";
      position: absolute;
      top: 0; left: 0;
      width: 100%; height: 100%;
      background: rgba(0, 0, 0, 0.6);
    }
    .hero-content {
      position: relative;
      z-index: 1;
    }
    .gallery img {
      border-radius: 10px;
      transition: transform 0.3s ease;
    }
    .gallery img:hover {
      transform: scale(1.05);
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
    .collab-section {
  background-color: #c42f7c;
  color: white;
  padding: 80px 0;
}

.collab-content {
  width: 80%;
  margin: 0 auto;
  text-align: left;   
}

.collab-content h2 {
  font-size: 2.5rem;
  font-weight: bold;
  margin-bottom: 20px;
}

.collab-btn {
  background: #fff;
  color: #000;
  font-weight: bold;
  font-size: 1.2rem;
  padding: 15px 30px;
  border: none;
  cursor: pointer;
  transition: 0.3s;
}

.collab-btn:hover {
  background: #000;
  color: #fff;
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
        <li class="nav-item"><a class="nav-link  " href="index.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link active" href="aboutus.jsp">About Us</a></li>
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
            <li><a class="dropdown-item" href="ArtistManagement.html">Artist Management</a></li>
          </ul>
        </li>
        <li class="nav-item"><a class="nav-link" href="UserDashboard.html">Bookings</a></li>
        <li class="nav-item"><a class="nav-link" href="Contact.jsp">Contact Us</a></li>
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
    <li><a class="dropdown-item" href="login.html">Login</a></li>
    <li><a class="dropdown-item d-none" href="#" id="logoutLink">Logout</a></li>
  </ul>
</div>


  </div>
</nav>

<!-- About Section -->
  <section class="hero d-flex">
  </div>
  <div class="hero-content container text-center col-lg-8 mx-auto">
  <h1 class="display-4 fw-bold">
    <span style="color: white;">About</span>
    <span style="color: #e4405f;">Us</span>
  </h1>
      <p class="lead"> We are one of the leading Event Management & Wedding Planning companies in India. 
    We are Event Plus and we celebrate your love, romance, success, money, health & wellbeing. 
    By organizing powerful & unforgettable celebrations & events, we create your D-day, 
    the best day and the best memory ever!</p>
</div>

</section>
<div class="text-center my-4">
  <h1 class="fw-bold display-5" style="color:#e4405f; letter-spacing:2px;">
   <span style="color: black;">Event</span>
    <span style="color: #e4405f;">Pics</span>
  </h1>
</div>

<!-- Gallery -->
<section class="container py-5">
  <div class="row g-4">
    <!-- Card 1 -->
    <div class="col-md-4 col-sm-6">
      <div class="card custom-card h-100 text-center">
        <img src="images/aboutus_1.jpg" class="card-img-top" alt="Wedding Decor">
      </div>
    </div>

    <!-- Card 2 -->
    <div class="col-md-4 col-sm-6">
      <div class="card custom-card h-100 text-center">
        <img src="images/aboutus_2.jpeg" class="card-img-top" alt="Wedding Management">
      </div>
    </div>

    <!-- Card 3 -->
    <div class="col-md-4 col-sm-6">
      <div class="card custom-card h-100 text-center">
        <img src="images/aboutus_3.jpg" class="card-img-top" alt="Conference Management">
      </div>
    </div>
  </div>
</section>

<!-- Vision Section -->
<section class="py-5">
  <div class="container">
    <div class="row align-items-center">
      <!-- Text -->
      <div class="col-md-6" data-aos="fade-right">
        <span class="badge bg-light text-dark mb-2">VISION</span>
        <h2 class="fw-bold">Driven By A Good Vision</h2>
        <p>
          Our vision is to establish ourselves as the foremost event management company in India, 
          dedicated to crafting experiences that etch cherished memories into the tapestry of your life. 
          We aspire to create impactful and transformational events that not only celebrate your success 
          but also translate it into tangible value.
        </p>
      </div>
      <!-- Image -->
      <div class="col-md-6 text-center" data-aos="fade-left">
        <img src="images/aboutus_4.jpg" class="img-fluid rounded shadow" alt="Vision Image">
      </div>
    </div>
  </div>
</section>

<!-- Work Section -->
<section class="py-5 bg-light">
  <div class="container">
    <div class="row align-items-center">
      <!-- Image -->
      <div class="col-md-6 text-center" data-aos="fade-right">
        <img src="images/aboutus_5.webp" class="img-fluid rounded shadow" alt="Work Image">
      </div>
      <!-- Text -->
      <div class="col-md-6" data-aos="fade-left">
        <span class="badge bg-dark text-white mb-2">WORK</span>
        <h2 class="fw-bold">What We Do?</h2>
        <p>
          We specialize in creating award-winning events, positioning ourselves among the top event 
          planning companies in the country. As your comprehensive event planner, we serve as your 
          go-to resource for all your significant occasions. Our approach involves starting from 
          scratch, meticulously crafting a unique blueprint tailored to your specific needs.
        </p>
      </div>
    </div>
  </div>
</section>

<!-- Collaboration Section -->
<section class="collab-section">
  <div class="collab-content">
    <h2>Looking for a collaboration?</h2>
    <button class="collab-btn" data-bs-toggle="modal" data-bs-target="#contactModal">
      Let’s talk — Send a message
    </button>
  </div>
</section>

<!-- Contact Modal -->
<div class="modal fade" id="contactModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content p-4">
      <h3 class="mb-3">Contact Us</h3>
     <form action="aboutus" method="post">
  <div class="mb-3">
    <input type="text" name="name" class="form-control" placeholder="Name" required>
  </div>
  <div class="mb-3">
    <input type="email" name="email" class="form-control" placeholder="Email Address" required>
  </div>
  <div class="mb-3">
    <input type="tel" name="phone" class="form-control" placeholder="Phone">
  </div>
  <div class="mb-3">
    <textarea name="message" class="form-control" placeholder="Message" rows="3"></textarea>
  </div>
  <button type="submit" class="btn btn-dark w-100">Send a message</button>
 	</form>
    </div>
  </div>
</div>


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
          <li><a href="aboutus.jsp" style="text-decoration: none;" class="footer-link">About</a></li>
          <li><a href="UserDashboard.jsp" style="text-decoration: none;" class="footer-link">Bookings</a></li>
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


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<!-- AOS Animation JS -->
<script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
<script>
  AOS.init({
    duration: 1000,  // animation speed (ms)
    once: true       // animation happens only once when scrolling
  });
</script>
<script>
document.addEventListener("DOMContentLoaded", function () {
  const loginForm = document.getElementById("loginForm");
  const loginLink = document.getElementById("loginLink");
  const logoutLink = document.getElementById("logoutLink");

  // Check login status on page load
  if (localStorage.getItem("loggedIn") === "true") {
    loginLink.classList.add("d-none");
    logoutLink.classList.remove("d-none");
  }

  // Login form submit
  loginForm.addEventListener("submit", function (e) {
    e.preventDefault();

    // Later you'll send these values to backend
    const username = document.getElementById("username").value;
    const password = document.getElementById("password").value;

    // For now: just simulate login
    localStorage.setItem("loggedIn", "true");
    loginLink.classList.add("d-none");
    logoutLink.classList.remove("d-none");

    const modal = bootstrap.Modal.getInstance(document.getElementById("loginModal"));
    modal.hide();
  });

  // Logout
  logoutLink.addEventListener("click", function () {
    localStorage.removeItem("loggedIn");
    loginLink.classList.remove("d-none");
    logoutLink.classList.add("d-none");
  });
});
</script>

</body>
</html>
    