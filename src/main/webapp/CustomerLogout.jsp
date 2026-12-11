<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<%
session.invalidate();
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="ISO-8859-1">
<title>Customer Logout</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{

    min-height:100vh;

    background:linear-gradient(135deg,#edf2ff,#dbeafe,#ede9fe);

    font-size:13px;

}

/* Header */

.header{

    height:68px;

    background:linear-gradient(90deg,#0f172a,#2563eb,#7c3aed);

    display:flex;

    justify-content:center;

    align-items:center;

    color:#fff;

    font-size:20px;

    font-weight:600;

    box-shadow:0 5px 18px rgba(0,0,0,.18);

}

/* Logout Card */

.logout-card{

    width:500px;

    margin:60px auto;

    background:rgba(255,255,255,.92);

    backdrop-filter:blur(15px);

    border-radius:18px;

    padding:35px;

    text-align:center;

    box-shadow:0 20px 45px rgba(0,0,0,.12);

    transition:.35s;

}

.logout-card:hover{

    transform:translateY(-5px);

}

/* Icon */

.icon{

    width:80px;

    height:80px;

    margin:auto;

    margin-bottom:20px;

    border-radius:50%;

    display:flex;

    justify-content:center;

    align-items:center;

    background:linear-gradient(135deg,#ef4444,#dc2626);

    color:#fff;

    font-size:34px;

    box-shadow:0 12px 25px rgba(239,68,68,.30);

}

/* Content */

.logout-card h2{

    font-size:22px;

    font-weight:700;

    color:#1e293b;

    margin-bottom:12px;

}

.logout-card p{

    font-size:13px;

    color:#64748b;

    line-height:1.7;

    margin-bottom:28px;

}

/* Button */

.home-btn{

    width:100%;

    height:45px;

    border:none;

    border-radius:10px;

    background:linear-gradient(135deg,#2563eb,#1d4ed8);

    color:#fff;

    font-size:13px;

    font-weight:600;

    display:flex;

    justify-content:center;

    align-items:center;

    gap:8px;

    transition:.3s;

}

.home-btn:hover{

    color:#fff;

    transform:translateY(-3px);

    box-shadow:0 12px 25px rgba(37,99,235,.30);

}

/* Footer */

.footer{

    text-align:center;

    margin-top:30px;

    font-size:12px;

    color:#64748b;

}

/* Responsive */

@media(max-width:600px){

.logout-card{

    width:92%;

    padding:25px;

}

.header{

    font-size:17px;

}

}

</style>

</head>

<body>

<div class="header">

<i class="bi bi-shop"></i>

&nbsp;&nbsp;

E-Store Customer Portal

</div>

<div class="logout-card">

<div class="icon">

<i class="bi bi-person-check-fill"></i>

</div>

<h2>

Signed Out Successfully

</h2>

<p>

Your customer session has been securely ended.
Thank you for shopping with the E-Store. We look forward to serving you again.

</p>

<a href="index.html" class="btn home-btn">

<i class="bi bi-house-door-fill"></i>

Return to Home

</a>

</div>

<div class="footer">

Copyright 2026 E-Store Management System | Customer Portal

</div>

</body>
</html>