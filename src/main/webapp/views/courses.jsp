<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Courses - CourseEnroll</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:#f5f7fa;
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
    padding:40px;
}

.heading h1{
    color:#0d6efd;
    margin-bottom:10px;
}

.heading p{
    color:#555;
}

/* Cards */

.container{
    width:90%;
    margin:auto;

    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(300px,1fr));
    gap:30px;
    margin-bottom:50px;
}

.card{
    background:white;
    border-radius:10px;
    overflow:hidden;
    box-shadow:0px 5px 15px rgba(0,0,0,.15);
    transition:.3s;
}

.card:hover{
    transform:translateY(-8px);
}

.card img{
    width:100%;
    height:220px;
    object-fit:cover;
}

.content{
    padding:20px;
}

.content h2{
    color:#0d6efd;
    margin-bottom:10px;
}

.content p{
    color:#555;
    line-height:1.6;
}

.fees{
    margin:15px 0;
    font-size:22px;
    color:green;
    font-weight:bold;
}

.btn{
    display:inline-block;
    width:100%;
    text-align:center;
    background:#0d6efd;
    color:white;
    padding:12px;
    border-radius:5px;
    text-decoration:none;
    font-weight:bold;
}

.btn:hover{
    background:#084298;
}

/* Footer */

footer{
    background:#0d6efd;
    color:white;
    text-align:center;
    padding:20px;
}

</style>

</head>

<body>

<!-- Navbar -->

<div class="navbar">

<h2>CourseEnroll</h2>

<div>


 <a href="/">Home</a>
        <a href="/enroll">Enroll</a>
        <a href="/login">Login</a>
        <a href="/register">Register</a>
        <!-- <a href="courses">Courses</a> -->
        <a href="/contact">Contact</a>


</div>

</div>

<!-- Heading -->

<div class="heading">

<h1>Our Popular Courses</h1>

<p>Choose your favorite technology and start your career today.</p>

</div>

<!-- Cards -->

<div class="container">

<!-- Java -->

<div class="card">

<img src="https://images.unsplash.com/photo-1515879218367-8466d910aaa4" alt="Java">

<div class="content">

<h2>Java Full Stack</h2>

<p>

Learn Core Java, Advanced Java, Spring Boot, Hibernate,
REST API, MySQL, HTML, CSS, JavaScript and React.

</p>

<div class="fees">
₹50,000
</div>

<a href="/enroll" class="btn">Enroll Now</a>

</div>

</div>

<!-- Python -->

<div class="card">

<img src="https://images.unsplash.com/photo-1526379095098-d400fd0bf935" alt="Python">

<div class="content">

<h2>Python Full Stack</h2>

<p>

Master Python, Django, Flask,
REST API, MySQL, HTML, CSS,
JavaScript and React.

</p>

<div class="fees">
₹60,000
</div>

<a href="/enroll" class="btn">Enroll Now</a>

</div>

</div>

<!-- .NET -->

<div class="card">

<img src="https://images.unsplash.com/photo-1517694712202-14dd9538aa97" alt=".NET">

<div class="content">

<h2>.NET Full Stack</h2>

<p>

Learn C#, ASP.NET Core,
Entity Framework,
SQL Server,
Angular and Web APIs.

</p>

<div class="fees">
₹80,000
</div>

<a href="/enroll" class="btn">Enroll Now</a>

</div>

</div>

<!-- MERN -->

<div class="card">

<img src="https://images.unsplash.com/photo-1555066931-4365d14bab8c" alt="MERN">

<div class="content">

<h2>MERN Stack</h2>

<p>

MongoDB,
Express JS,
React JS,
Node JS,
REST APIs and Deployment.

</p>

<div class="fees">
₹55,000
</div>

<a href="/enroll" class="btn">Enroll Now</a>

</div>

</div>

<!-- Data Science -->

<div class="card">

<img src="https://images.unsplash.com/photo-1551288049-bebda4e38f71" alt="Data Science">

<div class="content">

<h2>Data Science</h2>

<p>

Python,
NumPy,
Pandas,
Machine Learning,
Deep Learning,
Power BI and SQL.

</p>

<div class="fees">
₹75,000
</div>

<a href="/enroll" class="btn">Enroll Now</a>

</div>

</div>

<!-- UI UX -->

<div class="card">

<img src="https://images.unsplash.com/photo-1498050108023-c5249f4df085" alt="UI UX">

<div class="content">

<h2>UI / UX Design</h2>

<p>

Figma,
Adobe XD,
Wireframing,
Prototyping,
Responsive Design
and Design Systems.

</p>

<div class="fees">
₹40,000
</div>

<a href="/enroll" class="btn">Enroll Now</a>

</div>

</div>

</div>

<!-- Footer -->

<footer>

<h3>CourseEnroll</h3>

<p>

Learn Today. Lead Tomorrow.

</p>

<br>

<p>

© 2026 CourseEnroll | All Rights Reserved

</p>

</footer>


</body>
</html>