<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Student</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:linear-gradient(135deg,#4facfe,#00f2fe);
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

/* Form */

.container{
    width:500px;
    margin:40px auto;
    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0 0 15px rgba(0,0,0,.25);
}

h1{
    text-align:center;
    color:#0d6efd;
    margin-bottom:20px;
}

.success{
    background:#d4edda;
    color:#155724;
    padding:10px;
    border-radius:5px;
    text-align:center;
    margin-bottom:15px;
    font-weight:bold;
}

table{
    width:100%;
}

td{
    padding:8px;
}

input[type=text],
input[type=email],
select{
    width:100%;
    padding:10px;
    border:1px solid #ccc;
    border-radius:5px;
}

input[type=submit]{
    width:100%;
    padding:12px;
    background:#0d6efd;
    color:white;
    border:none;
    border-radius:5px;
    font-size:16px;
    cursor:pointer;
}

input[type=submit]:hover{
    background:#084298;
}

.error{
    color:red;
    font-size:13px;
}

/* Footer */

footer{
    background:#0d6efd;
    color:white;
    text-align:center;
    padding:15px;
    margin-top:30px;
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
    <!-- <a href="/enroll">Enroll</a> -->
    <a href="/getAllStudents">Students</a>
    <a href="/contact">Contact</a>
    <a href="/login">Login</a>
</div>

</div>

<!-- Form -->

<div class="container">

<h1>Student Enrollment Form</h1>

<c:if test="${not empty msg}">
    <div class="success">
        ${msg}
    </div>
</c:if>

<form:form action="/update" modelAttribute="student" method="post">

<form:hidden path="id"/>

<table>

<tr>
<td>Student Name :</td>
<td>
<form:input path="name" required="required"
pattern="[A-Za-z ]{3,40}"
title="Enter only alphabets (Minimum 3 letters)"/>
</td>
</tr>

<tr>
<td></td>
<td><form:errors path="name" cssClass="error"/></td>
</tr>

<tr>
<td>Student Email :</td>
<td>
<form:input path="email" type="email" required="required"/>
</td>
</tr>

<tr>
<td></td>
<td><form:errors path="email" cssClass="error"/></td>
</tr>

<tr>
<td>Student Mobile No :</td>
<td>
<form:input path="mobileno"
required="required"
pattern="[6-9][0-9]{9}"
maxlength="10"
title="Enter valid mobile number"/>
</td>
</tr>

<tr>
<td></td>
<td><form:errors path="mobileno" cssClass="error"/></td>
</tr>

<tr>
<td>Student Gender :</td>
<td>
<form:radiobutton path="gender" value="Male"/> Male
<form:radiobutton path="gender" value="Female"/> Female
</td>
</tr>

<tr>
<td></td>
<td><form:errors path="gender" cssClass="error"/></td>
</tr>

<tr>
<td>Student Address :</td>
<td>
<form:select path="address">
<form:option value="">--Select City--</form:option>
<form:option value="Pune">Pune</form:option>
<form:option value="Delhi">Delhi</form:option>
<form:option value="Mumbai">Mumbai</form:option>
<form:option value="Amravati">Amravati</form:option>
</form:select>
</td>
</tr>

<tr>
<td></td>
<td><form:errors path="address" cssClass="error"/></td>
</tr>

<tr>
<td>Select Course :</td>
<td>
<form:select path="course">
<form:option value="">--Select Course--</form:option>
<form:option value="Java Full Stack">Java Full Stack</form:option>
<form:option value="Python Full Stack">Python Full Stack</form:option>
<form:option value="Data Science">Data Science</form:option>
<form:option value="C++">C++</form:option>
<form:option value=".Net">.Net</form:option>
</form:select>
</td>
</tr>

<tr>
<td></td>
<td><form:errors path="course" cssClass="error"/></td>
</tr>

<tr>
<td>Preferred Timing :</td>
<td>
<form:checkbox path="timings" value="Morning"/> Morning
<form:checkbox path="timings" value="Afternoon"/> Afternoon
<form:checkbox path="timings" value="Evening"/> Evening
</td>
</tr>

<tr>
<td></td>
<td><form:errors path="timings" cssClass="error"/></td>
</tr>

</table>

<br>

<input type="submit" value="Update Student">

</form:form>

</div>

<footer>
© 2026 CourseEnroll | Learn Today, Lead Tomorrow.
</footer>

</body>
</html>