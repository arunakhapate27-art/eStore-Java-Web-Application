<%@page import="com.bean.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<%
AdminBean abean=(AdminBean)session.getAttribute("adminbean");
String data=(String)request.getAttribute("data");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin Message</title>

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
    background:#f4f7fc;
}

/* Header */

.header{
    height:70px;
    background:#1e3a8a;
    color:white;
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:0 40px;
    box-shadow:0 3px 10px rgba(0,0,0,.15);
}

.header h3{
    margin:0;
    font-weight:600;
}

.logout-btn{
    text-decoration:none;
    background:#dc3545;
    color:white;
    padding:10px 18px;
    border-radius:8px;
    font-weight:600;
    transition:.3s;
}

.logout-btn:hover{
    background:#bb2d3b;
    color:white;
}

/* Card */

.message-card{
    width:550px;
    margin:70px auto;
    background:white;
    border-radius:15px;
    padding:40px;
    text-align:center;
    box-shadow:0 8px 20px rgba(0,0,0,.10);
}

.icon{
    width:90px;
    height:90px;
    margin:auto;
    border-radius:50%;
    background:#2563eb;
    color:white;
    display:flex;
    justify-content:center;
    align-items:center;
    font-size:40px;
    margin-bottom:20px;
}

.message-card h2{
    color:#1e293b;
    margin-bottom:10px;
}

.message-card p{
    color:#64748b;
    font-size:17px;
    margin-bottom:30px;
}

.menu-btn{
    display:block;
    width:100%;
    text-decoration:none;
    padding:14px;
    margin-top:15px;
    border-radius:8px;
    font-weight:600;
    transition:.3s;
}

.menu-btn:hover{
    transform:translateY(-3px);
}

.footer{
    text-align:center;
    margin-top:30px;
    color:#6b7280;
    font-size:14px;
}

</style>

</head>

<body>

<div class="header">

    <h3>
        <i class="bi bi-shop"></i>
        E-Store Admin
    </h3>

    <a href="Logout" class="logout-btn">
        <i class="bi bi-box-arrow-right"></i>
        Logout
    </a>

</div>

<div class="message-card">

    <div class="icon">
        <i class="bi bi-check-circle-fill"></i>
    </div>

    <h2>
        Hello, <%=abean.getA_fname()%>
    </h2>

    <p>
        <%=data%>
    </p>

    <a href="AddProduct.html" class="btn btn-primary menu-btn">
        <i class="bi bi-plus-circle-fill"></i>
        Add Product
    </a>

    <a href="view1" class="btn btn-success menu-btn">
        <i class="bi bi-box-seam-fill"></i>
        View Products
    </a>

    <a href="Logout" class="btn btn-danger menu-btn">
        <i class="bi bi-box-arrow-right"></i>
        Logout
    </a>

</div>

<div class="footer">

    Copyright 2026 E-Store Management System

</div>

</body>
</html>