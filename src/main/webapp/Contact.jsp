<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>


<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Contact Us — EventPlus</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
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
      background-color: #f5f5f5;
    }

    .navbar {
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    }
      .hero {
      background: url("images/event.webp") no-repeat center center/cover;
      min-height: 90vh;
      display: flex;
      align-items: center;
      justify-content: center;
      color: white;
      text-align: center;
      position: relative;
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
    .contact-section {
      padding: 80px 0;
    }

    .contact-form {
      background: #fff;
      padding: 40px;
      border-radius: 12px;
      box-shadow: 0 6px 20px rgba(0,0,0,0.1);
    }

    .contact-form input,
    .contact-form textarea {
      background-color: #ebedf2;
      border: none;
      border-radius: 6px;
      padding: 12px 15px;
      margin-bottom: 15px;
    }

    .contact-form button {
      background-color: #e91e63;
      color: white;
      font-weight: bold;
      border: none;
      padding: 12px 25px;
      border-radius: 6px;
      width: 100%;
      transition: background 0.3s;
    }

    .contact-form button:hover {
      background-color: #d81b60;
    }

    .contact-info h4 {
      font-weight: 600;
      margin-bottom: 20px;
    }

    .contact-info .info-item {
      display: flex;
      align-items: center;
      margin-bottom: 15px;
    }

    .contact-info .info-item i {
      font-size: 24px;
      color: #0d6efd;
      margin-right: 15px;
    }

    /* Social Icons */
    .social-icons a {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      width: 45px;
      height: 45px;
      border-radius: 50%;
      font-size: 20px;
      color: #fff;
      margin-right: 12px;
      transition: transform 0.3s ease;
    }
    .social-icons a:hover {
      transform: scale(1.15);
    }
    .social-icons .instagram { background: #e4405f; }
    .social-icons .facebook { background: #1877f2; }
    .social-icons .twitter { background: #000; }
    .social-icons .whatsapp { background: #25d366; }

    .map-container {
      margin-top: 50px;
      border-radius: 12px;
      overflow: hidden;
      box-shadow: 0 6px 20px rgba(0,0,0,0.1);
    }

    .footer {
      background: #111;
      color: #bbb;
      padding: 50px 0 20px;
    }
    .footer h5 {
      color: #fff;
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
        <li class="nav-item"><a class="nav-link " href="index.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="aboutus.jsp">About Us</a></li>
         <li class="nav-item dropdown">
           <a class="nav-link" href="#" id="servicesDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
           Services
           </a>
          <ul class="dropdown-menu" aria-labelledby="servicesDropdown">
            <li><a class="dropdown-item" href="WeddingDecor.html">Wedding Decor</a></li>
            <li><a class="dropdown-item" href="WeddingManagement.html">Wedding Management</a></li>
            <li><a class="dropdown-item" href="Conferencemanagement.html">Conference Management</a></li>
              <li><a class="dropdown-item" href="ProductLaunch.html">Product Launch</a></li>
            <li><a class="dropdown-item" href="AwardCeremonies.html">Award Ceremonies</a></li>
           <!-- <li><a class="dropdown-item" href="services.html#mice">MICE</a></li> -->
            <li><a class="dropdown-item" href="VirtualEvent.html">Virtual Event</a></li>
            <li><a class="dropdown-item" href="Exhibition.html">Exhibition & Trade Fair</a></li>
            <li><a class="dropdown-item" href="ArtistManagement.html">Artist Management</a></li>
          </ul>
        </li>
        <li class="nav-item"><a class="nav-link" href="UserDashboard.jsp">Bookings</a></li>
        <li class="nav-item"><a class="nav-link active" href="Contact.jsp">Contact Us</a></li>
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
 <section class="hero d-flex">
  <div class="hero-content container text-center">
    <h1 class="display-4 fw-bold">
      <span style="color: white;">Contact</span>
      <span style="color: #e4405f;">Us</span>
    </h1>
    <p class="lead">Need any help? Get in touch and feel free to write to us</p>
    <a href="#" class="btn btn-primary btn-lg mt-3">Request Quote</a>
  </div>
</section>
<!-- Contact Section -->
<section class="contact-section">
  <div class="container">
    <div class="row g-5">
      
      <!-- Contact Form -->
      <div class="col-lg-7">
        <div class="contact-form">
          <h3 class="mb-4">Get in Touch</h3>
        <form action="Contact" method="post">
  <input type="text" name="name" placeholder="Enter Name" required>
  <div class="row g-3">
    <div class="col-md-6">
      <input type="email" name="email" placeholder="Enter Email" required>
    </div>
    <div class="col-md-6">
      <input type="text" name="phone" placeholder="Enter Phone">
    </div>
  </div>
  <textarea name="message" rows="6" placeholder="Your Message" required></textarea>
  <button type="submit">Submit Message</button>
</form>
        
        </div>
      </div>

      <!-- Contact Info -->
      <div class="col-lg-5">
        <div class="contact-info">
          <h4>For more enquiries?</h4>
          <p>You can reach out to us using these details</p>
          <div class="info-item">
            <i class="bi bi-telephone-fill"></i>
            <div>
              <strong>Phone</strong><br> 
              <a href="tel:0558715098" class="text-decoration-none text-dark">0558715098</a>
            </div>
          </div>
          <div class="info-item">
            <i class="bi bi-envelope-fill"></i>
            <div>
              <strong>Email</strong><br> 
              <a href="mailto:support@event-pulse.com" class="text-decoration-none text-dark">support@event-pulse.com</a>
            </div>
          </div>

          <!-- Social Media -->
          <h5 class="mt-4">Follow Us</h5>
          <div class="social-icons d-flex">
            <a href="https://www.instagram.com/" target="_blank" class="instagram"><i class="bi bi-instagram"></i></a>
            <a href="https://www.facebook.com/" target="_blank" class="facebook"><i class="bi bi-facebook"></i></a>
            <a href="https://x.com/" target="_blank" class="twitter"><i class="bi bi-twitter-x"></i></a>
            <a href="https://wa.me/0558715098" target="_blank" class="whatsapp"><i class="bi bi-whatsapp"></i></a>
          </div>
        </div>
      </div>
    </div>

    <!-- Google Map -->
    <div class="map-container mt-5">
      <iframe 
         src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d30469.20724009134!2d77.13748629515987!3d11.352759700000001!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3ba8e195ebbd3831%3A0xa9e5914802227dfa!2sPuliampatti%2C%20Tamil%20Nadu%20638459%2C%20India!5e0!3m2!1sen!2sin!4v1694700000000!5m2!1sen!2sin" 
        width="100%" height="350" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade">
      </iframe>
    </div>

  </div>
</section>

<!-- Footer -->
<footer class="footer">
  <div class="container">
    <div class="row">
      <div class="col-md-3 col-sm-6 mb-4">
        <h5>Services</h5>
        <ul class="list-unstyled">
          <li><a class="footer-link" href="WeddingDecor.html">Wedding Decor</a></li>
          <li><a class="footer-link" href="WeddingManagement.html">Wedding Management</a></li>
          <li><a class="footer-link" href="Conferencemanagement.html">Conference Management</a></li>
          <li><a class="footer-link" href="ProductLaunch.html">Product Launch</a></li>
          <li><a class="footer-link" href="AwardCeremonies.html">Award Ceremonies</a></li>
        </ul>
      </div>
      <div class="col-md-3 col-sm-6 mb-4">
        <h5>Services</h5>
        <ul class="list-unstyled">
          <li><a class="footer-link" href="VirtualEvent.html">Virtual Event</a></li>
          <li><a class="footer-link" href="Exhibition.html">Exhibition & Trade Fair</a></li>
          <li><a class="footer-link" href="ArtistManagement.html">Artist Management</a></li>
        </ul>
      </div>
      <div class="col-md-3 col-sm-6 mb-4">
        <h5>Pages</h5>
        <ul class="list-unstyled">
          <li><a class="footer-link" href="aboutus.jsp">About us</a></li>
          <li><a class="footer-link" href="UserDashbord.jsp">Bookings</a></li>
          <li><a class="footer-link" href="Contact.jsp">Contact</a></li>
        </ul>
      </div>
      <div class="col-md-3 col-sm-6 mb-4">
        <h5>Company</h5>
        <ul class="list-unstyled">
          <li><a class="footer-link" href="termsandconditions.html">Terms & Conditions</a></li>
          <li><a class="footer-link" href="privacypolicy.html">Privacy Policy</a></li>
        </ul>
      </div>
    </div>
  </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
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

</body>
</html>
    