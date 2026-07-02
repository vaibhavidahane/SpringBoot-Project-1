<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Contact Us - CourseEnroll</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}


   body{
    margin: 0;
    font-family: Arial, sans-serif;
    background:
        linear-gradient(rgba(255,255,255,0.6), rgba(255,255,255,0.6)),
        url("https://images.unsplash.com/photo-1521791136064-7986c2920216") no-repeat center center fixed;
    background-size: cover;
}


/* Navbar */

.navbar{
    background:#0d6efd;
    color:white;
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:15px 50px;
}

.navbar h2{
    color:white;
}

.navbar a{
    color:white;
    text-decoration:none;
    margin-left:20px;
    font-weight:bold;
}

.navbar a:hover{
    text-decoration:underline;
}

/* Heading */

.heading{
    text-align:center;
    padding:40px 20px;
}

.heading h1{
    color:#0d6efd;
    font-size:38px;
}

.heading p{
    color:#666;
    margin-top:10px;
}

/* Main Section */

.container{
    width:90%;
    max-width:1100px;
    margin:30px auto;
    display:flex;
    gap:40px;
    flex-wrap:wrap;
}

/* Contact Info */

.contact-info{
    flex:1;
    min-width:300px;
    background:white;
  
    padding:30px;
    border-radius:10px;
    box-shadow:0 5px 15px rgba(0,0,0,0.15);
}

.contact-info h2{
    color:#0d6efd;
    margin-bottom:20px;
}

.contact-info p{
    margin:18px 0;
    color:#555;
    font-size:17px;
}

/* Form */

.contact-form{
    flex:1;
    min-width:300px;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 5px 15px rgba(0,0,0,0.15);
}

.contact-form h2{
    color:#0d6efd;
    margin-bottom:20px;
}

.contact-form input,
.contact-form textarea{

    width:100%;
    padding:12px;
    margin:12px 0;
    border:1px solid #ccc;
    border-radius:5px;
    font-size:15px;
}

.contact-form textarea{
    resize:none;
    height:140px;
}

.contact-form button{

    width:100%;
    background:#0d6efd;
    color:white;
    border:none;
    padding:14px;
    font-size:17px;
    border-radius:5px;
    cursor:pointer;
}

.contact-form button:hover{

    background:#084298;
}

/* Footer */

footer{
    background:#0d6efd;
    color:white;
    text-align:center;
    padding:20px;
    margin-top:50px;
}

</style>

</head>

</html>

<body>

<!-- Navbar -->

<div class="navbar">

<h2>CourseEnroll</h2>

<div>
<a href="/">Home</a>
<a href="/courses">Courses</a>
<a href="/enroll">Enroll</a>
<a href="/login">Login</a>
<!-- <a href="/contact">Contact</a> -->
<a href="/register">Register</a>
</div>

</div>

<!-- Heading -->

<div class="heading">

<h1>Contact Us</h1>

<p>Have questions? We'd love to hear from you.</p>

</div>

<!-- Contact Section -->

<div class="container">

<div class="contact-info">

<h2>Get In Touch</h2>

<p>📍 Address: Pune, Maharashtra, India</p>

<p>📞 Phone: +91 98765 43210</p>

<p>📧 Email: support@courseenroll.com</p>

<p>🕒 Working Hours:<br>
Monday - Saturday<br>
9:00 AM - 7:00 PM
</p>

</div>

<div class="contact-form">

<h2>Send a Message</h2>

<form action="#" method="post">

<input type="text" placeholder="Your Name" required>

<input type="email" placeholder="Your Email" required>

<input type="text" placeholder="Subject" required>

<textarea placeholder="Write your message here..." required></textarea>

<button type="submit">Send Message</button>

</form>

</div>

</div>

<!-- Footer -->

<footer>

<h3>CourseEnroll</h3>

<p>Learn Today • Lead Tomorrow</p>

<br>

<p>© 2026 CourseEnroll. All Rights Reserved.</p>

</footer>

</body>
</html>







</body>
</html>