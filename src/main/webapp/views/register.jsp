
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register - CourseEnroll</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, sans-serif;
}

body{
    background:
        linear-gradient(rgba(255,255,255,0.65), rgba(255,255,255,0.65)),
        url("https://images.unsplash.com/photo-1522202176988-66273c2fd55f") no-repeat center center fixed;
    background-size:cover;
}

/* Navbar */

.navbar{
    background:#0d6efd;
    color:white;
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:15px 40px;
}

.navbar h2{
    margin:0;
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

/* Form Container */

.container{
    display:flex;
    justify-content:center;
    align-items:center;
    min-height:85vh;
}

.register-box{
    width:420px;
    background:white;
    padding:35px;
    border-radius:12px;
    box-shadow:0 8px 20px rgba(0,0,0,.2);
}

.register-box h2{
    text-align:center;
    color:#0d6efd;
    margin-bottom:25px;
}

.input-group{
    margin-bottom:18px;
}

.input-group label{
    display:block;
    margin-bottom:6px;
    font-weight:bold;
    color:#333;
}

.input-group input,
.input-group select{
    width:100%;
    padding:12px;
    border:1px solid #ccc;
    border-radius:6px;
    font-size:15px;
}

.input-group input:focus,
.input-group select:focus{
    border-color:#0d6efd;
    outline:none;
}

.btn{
    width:100%;
    padding:13px;
    background:#0d6efd;
    color:white;
    border:none;
    border-radius:6px;
    font-size:17px;
    cursor:pointer;
    transition:0.3s;
}

.btn:hover{
    background:#084298;
}

.login-link{
    text-align:center;
    margin-top:18px;
}

.login-link a{
    color:#0d6efd;
    text-decoration:none;
    font-weight:bold;
}

.login-link a:hover{
    text-decoration:underline;
}

/* Footer */

footer{
    background:#0d6efd;
    color:white;
    text-align:center;
    padding:15px;
}

</style>

</head>
<body>

<!-- Navbar -->

<div class="navbar">
    <h2>CourseEnroll</h2>

    <div>
        <a href="/">Home</a>
        <a href="/courses">Courses</a>
        <a href="/enroll">Enroll</a>
        <a href="/contact">Contact</a>
        <a href="/login">Login</a>
       <!--  <a  href="/register"></a> -->
    </div>
</div>

<!-- Register Form -->

<div class="container">

<div class="register-box">


<h2>Create Account</h2>



<h2>Create Account</h2>

<c:if test="${not empty msg}">
    <div style="background:#d4edda;
                color:#155724;
                padding:10px;
                margin-bottom:15px;
                border-radius:5px;
                text-align:center;">
        ${msg}
    </div>
</c:if>








<form action="/register" method="post">

<div class="input-group">
<label>Full Name</label>
<input type="text" name="name" placeholder="Enter your full name" required>
</div>

<div class="input-group">
<label>Email</label>
<input type="email" name="email" placeholder="Enter your email" required>
</div>

<div class="input-group">
<label>Mobile Number</label>
<input type="tel" name="mobile" placeholder="Enter your mobile number" required>
</div>

<div class="input-group">
<label>Course</label>
<select name="course" required>
    <option value="">-- Select Course --</option>
    <option>Java Full Stack</option>
    <option>Python Full Stack</option>
    <option>.NET Full Stack</option>
    <option>MERN Stack</option>
    <option>Data Science</option>
</select>
</div>

<div class="input-group">
<label>Password</label>
<input type="password" name="password" placeholder="Create a password" required>
</div>

<div class="input-group">
<label>Confirm Password</label>
<input type="password" name="confirmPassword" placeholder="Confirm your password" required>
</div>

<button type="submit" class="btn">Register</button>

</form>

<div class="login-link">
Already have an account?
<a href="/login">Login Here</a>
</div>

</div>

</div>

<!-- Footer -->

<footer>
<p>© 2026 CourseEnroll | Learn Today, Lead Tomorrow.</p>
</footer>

</body>


</html>