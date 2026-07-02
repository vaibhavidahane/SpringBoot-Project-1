<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login - CourseEnroll</title>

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
    url("https://images.unsplash.com/photo-1522202176988-66273c2fd55f")
    no-repeat center center fixed;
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

/* Login Box */

.container{
    display:flex;
    justify-content:center;
    align-items:center;
    min-height:85vh;
}

.login-box{
    width:400px;
    background:white;
    padding:35px;
    border-radius:12px;
    box-shadow:0 8px 20px rgba(0,0,0,.2);
}

.login-box h2{
    text-align:center;
    color:#0d6efd;
    margin-bottom:25px;
}

/* Input Fields */

.input-group{
    margin-bottom:20px;
}

.input-group label{
    display:block;
    margin-bottom:6px;
    font-weight:bold;
}

.input-group input{
    width:100%;
    padding:12px;
    border:1px solid #ccc;
    border-radius:6px;
    font-size:15px;
}

.input-group input:focus{
    border-color:#0d6efd;
    outline:none;
}

/* Remember Me */

.options{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:20px;
    font-size:14px;
}

.options a{
    text-decoration:none;
    color:#0d6efd;
}

.options a:hover{
    text-decoration:underline;
}

/* Button */

.btn{
    width:100%;
    padding:13px;
    background:#0d6efd;
    color:white;
    border:none;
    border-radius:6px;
    font-size:17px;
    cursor:pointer;
    transition:.3s;
}

.btn:hover{
    background:#084298;
}

/* Register Link */

.register-link{
    text-align:center;
    margin-top:20px;
}

.register-link a{
    color:#0d6efd;
    text-decoration:none;
    font-weight:bold;
}

.register-link a:hover{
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
<a href="/register">Register</a>
</div>

</div>

<!-- Login Form -->

<div class="container">

<div class="login-box">

<h2>Student Login</h2>

<form action="/login" method="post">

<div class="input-group">
<label>Email Address</label>
<input type="email" name="email" placeholder="Enter your email" required>
</div>

<div class="input-group">
<label>Password</label>
<input type="password" name="password" placeholder="Enter your password" required>
</div>

<div class="options">
<label>
<input type="checkbox"> Remember Me
</label>

<a href="#">Forgot Password?</a>
</div>

<!--<button type="submit" class="btn">Login</button>  -->
<a href="/"  class="btn">Login</a>


</form>

<div class="register-link">
Don't have an account?
<a href="/register">Create Account</a>
</div>

</div>

</div>

<!-- Footer -->

<footer>
<p>© 2026 CourseEnroll | Learn Today, Lead Tomorrow.</p>
</footer>

</body>
</html>