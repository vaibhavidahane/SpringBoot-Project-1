<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Students</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, Helvetica, sans-serif;
}

body{
    background:#f4f7fc;
}

/* Navbar */

.navbar{
    background:#0d6efd;
    padding:15px 50px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.logo{
    color:white;
    font-size:28px;
    font-weight:bold;
}

.nav-links{
    list-style:none;
    display:flex;
}

.nav-links li{
    margin-left:25px;
}

.nav-links a{
    color:white;
    text-decoration:none;
    font-size:17px;
    transition:.3s;
}

.nav-links a:hover{
    color:yellow;
}

/* Heading */

.container{
    width:90%;
    margin:40px auto;
}

.container h2{
    text-align:center;
    color:#0d6efd;
    margin-bottom:25px;
}

/* Table */

table{
    width:100%;
    border-collapse:collapse;
    background:white;
    box-shadow:0 5px 15px rgba(0,0,0,.15);
}

table th{
    background:#0d6efd;
    color:white;
    padding:15px;
}

table td{
    padding:12px;
    text-align:center;
    border-bottom:1px solid #ddd;
}

table tr:nth-child(even){
    background:#f8f9fa;
}

table tr:hover{
    background:#dbe9ff;
}

.edit-btn{
    background:#0d6efd;
    color:white;
    padding:8px 15px;
    text-decoration:none;
    border-radius:5px;
    font-size:14px;
}

.edit-btn:hover{
    background:#084298;
}

.delete-btn{
    background:#dc3545;
    color:white;
    padding:8px 15px;
    text-decoration:none;
    border-radius:5px;
    font-size:14px;
}

.delete-btn:hover{
    background:#bb2d3b;
}

/* Button */

.btn{
    background:#198754;
    color:white;
    text-decoration:none;
    padding:10px 18px;
    border-radius:5px;
    display:inline-block;
    margin-bottom:20px;
}

.btn:hover{
    background:#146c43;
}

.footer{
    text-align:center;
    padding:20px;
    margin-top:40px;
    background:#0d6efd;
    color:white;
}
#okk{
font-size:18px;
padding-top:25px;
color:blue;
}

</style>

</head>
<body>

<!-- Navbar -->

<nav class="navbar">

<div class="logo">
CourseEnroll
</div>

<ul class="nav-links">
<li><a href="/">Home</a></li>
<li><a href="/register">Register</a></li>
<li><a href="/courses">Courses</a></li>
<!-- <li><a href="/getAllstudents">Students</a></li> -->
</ul>

</nav>

<div id="okk">Total students: ${students.size()}</div>

<div class="container">

<h2>All Enrolled Students</h2>

<a href="/enroll" class="btn">+ Add New Student</a>

<table>

<tr>
    <th>ID</th>
    <th>Name</th>
    
    <th>Course</th>
    <th>Email</th>
    <th>Address</th>
    <th>Timing</th>
    <th>Gender</th>
    <th>Fees</th>
    <th>Mobile No</th>
    <th>Update</th>
    <th>Delete</th>
</tr>

<c:forEach var="student" items="${students}">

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


<td>
        <a href="/edit/${student.id}" class="edit-btn">Edit</a>
    </td>

    <td>
        <a href="/delete/${student.id}"
           class="delete-btn"
           onclick="return confirm('Are you sure you want to delete this student?')">
           Delete
        </a>
    </td>

</tr>

</c:forEach>

</table>

</div>

<div class="footer">
© 2026 Arya & Java | Student Management System
</div>

</body>
</html>