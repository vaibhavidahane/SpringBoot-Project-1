<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Dashboard</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, Helvetica, sans-serif;
}

body{
    background:linear-gradient(135deg,#4facfe,#00f2fe);
    min-height:100vh;
}

/* Navigation Bar */

.navbar{
    background:#0d6efd;
    color:white;
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:15px 40px;
}

.logo{
    font-size:28px;
    font-weight:bold;
}

.nav-links a{
    color:white;
    text-decoration:none;
    margin-left:20px;
    font-size:16px;
    transition:0.3s;
}

.nav-links a:hover{
    color:yellow;
}

/* Dashboard Card */

.container{
    width:90%;
    max-width:1100px;
    margin:40px auto;
    background:white;
    padding:30px;
    border-radius:12px;
    box-shadow:0 8px 20px rgba(0,0,0,0.25);
}

.container h1{
    text-align:center;
    color:#0d6efd;
    margin-bottom:25px;
}

/* Table */

table{
    width:100%;
    border-collapse:collapse;
}

table th{
    background:#0d6efd;
    color:white;
    padding:14px;
}

table td{
    padding:12px;
    text-align:center;
    border:1px solid #ddd;
}

table tr:nth-child(even){
    background:#f5f5f5;
}

table tr:hover{
    background:#dbeafe;
}

</style>

</head>
<body>

<div class="navbar">

    <div class="logo">CourseEnroll</div>

    <div class="nav-links">
        <a href="/">Home</a>
        <a href="/login">Login</a>
        <a href="/contact">Contact</a>
        <a href="/courses">Courses</a>
       
    </div>

</div>

<div class="container">

<h1>Student Dashboard</h1>

<table>

<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Course</th>
    <th>Email</th>
    <th>Address</th>
    <th>Timing</th>
    <th>Gender</th>
    <th>Course Fees</th>
    <th>Mobile No</th>
</tr>

<tr>
    <td>${student.id}</td>
    <td>${student.name}</td>
    <td>${student.course}</td>
    <td>${student.email}</td>
    <td>${student.address}</td>
    <td>${student.timings}</td>
    <td>${student.gender}</td>
    <td>₹ ${student.courseFees}</td>
    <td>${student.mobileno}</td>
</tr>

</table>

</div>

</body>
</html>