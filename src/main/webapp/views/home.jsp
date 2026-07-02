<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<style>
body {
    margin: 0;
    font-family: Arial, sans-serif;

    background:
        linear-gradient(rgba(0,0,0,0.3), rgba(0,0,0,0.3)),
        url('https://images.unsplash.com/photo-1522071820081-009f0129c71c') no-repeat center center fixed;
    background-size: cover;





    display: flex;
    flex-direction: column;
    min-height: 100vh;
}


/*body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: url('https://images.unsplash.com/photo-1522071820081-009f0129c71c') no-repeat center center fixed;
background:
    linear-gradient(rgba(0,0,0,0.3), rgba(0,0,0,0.3)),
    url('https://images.unsplash.com/photo-1522071820081-009f0129c71c') no-repeat center center fixed;
background-size: cover;
}*/

/* Navbar */
.navbar {
    display: flex;
    justify-content: space-between;
    align-items: center;

    background: #0d6efd;
    padding: 15px 30px;
    color: white;
}

.navbar h2 {
    margin: 0;
}

.navbar a {
    color: white;
    text-decoration: none;
    margin-left: 15px;
    font-weight: bold;
}

.navbar a:hover {
    text-decoration: underline;
}

/* Hero Section */

.hero {
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    flex: 1;
    text-align: center;
}





/*.hero {
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;

    height: 80vh;
    text-align: center;
}*/

.hero h1 {
    font-size: 40px;
    color: white;
}

.hero p {
    font-size: 18px;
    color: white;
    margin: 10px 0 20px;
}

/* Button */
.btn {
    padding: 12px 25px;
    background: #0d6efd;
    color: white;
    border: none;
    border-radius: 5px;
    text-decoration: none;
    font-size: 16px;
}

.btn:hover {
    background: #084298;
}
/* Footer */
.footer {
    background: #0d6efd;
    color: white;
    text-align: center;
    padding: 20px 10px;
}

.footer p {
    margin: 5px 0;
}

.footer a {
    color: white;
    text-decoration: none;
    margin: 0 10px;
}

.footer a:hover {
    text-decoration: underline;
}

</style>

</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <h2>CourseEnroll</h2>

    <div>
        <!-- <a href="/">Home</a> -->
        <a href="/enroll">Enroll</a>
        <a href="/login">Login</a>
        <a href="/contact">Contact</a>
        <a href="courses">Courses</a>
      <!--   <a href="/register">Register</a> --> 
        <a href="getAllStudents">Get All Enrolled Students</a>
            </div>
</div>

<!-- Hero Section -->
<div class="hero">
    <h1>Welcome to Course Enrollment System</h1>
    <p>Enroll in Java, Python, .NET and Full Stack courses easily</p>

    <a href="/enroll" class="btn">Get Started</a>
</div>

<!-- Footer -->
<footer class="footer">
    <p>&copy; 2026 CourseEnroll. All Rights Reserved.</p>

    <p>
        <a href="/">Home</a> |
        <a href="/enroll">Enroll</a> |
        <a href="#">About Us</a> |
        <a href="#">Contact</a>
    </p>

    <p>Email: support@courseenroll.com | Phone: +91 98765 43210</p>
</footer>


</body>
</html>