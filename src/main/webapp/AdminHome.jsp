<%@page import="com.bean.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<%
AdminBean abean = (AdminBean)session.getAttribute("adminbean");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin Dashboard</title>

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
    background:linear-gradient(135deg,#edf2ff,#dbeafe,#ede9fe);
    min-height:100vh;
    font-size:13px;
}

/* Header */

.header{
    height:68px;
    background:linear-gradient(90deg,#0f172a,#2563eb,#7c3aed);
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:0 35px;
    color:#fff;
    box-shadow:0 5px 18px rgba(0,0,0,.18);
}

.header h3{
    margin:0;
    font-size:20px;
    font-weight:600;
}

.logout-btn{
    text-decoration:none;
    color:#fff;
    background:linear-gradient(135deg,#ef4444,#dc2626);
    padding:9px 18px;
    border-radius:10px;
    font-size:13px;
    font-weight:600;
    transition:.3s;
}

.logout-btn:hover{
    color:#fff;
    transform:translateY(-2px);
    box-shadow:0 10px 20px rgba(239,68,68,.35);
}

/* Main Container */

.container-box{
    width:92%;
    max-width:1200px;
    margin:35px auto;
}

/* Welcome Card */

.welcome-box{
    background:rgba(255,255,255,.92);
    backdrop-filter:blur(15px);
    border-radius:18px;
    padding:28px;
    box-shadow:0 15px 35px rgba(0,0,0,.10);
    margin-bottom:35px;
}

.welcome-box h2{
    color:#1e293b;
    font-size:22px;
    font-weight:700;
    margin-bottom:8px;
}

.welcome-box p{
    color:#64748b;
    font-size:13px;
    margin:0;
}

/* Dashboard Cards */

.card-grid{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(280px,1fr));
    gap:28px;
}

.menu-card{
    text-decoration:none;
    color:#fff;
    background:linear-gradient(135deg,#2563eb,#7c3aed);
    border-radius:18px;
    padding:30px;
    box-shadow:0 15px 30px rgba(37,99,235,.25);
    transition:.35s;
}

.menu-card:hover{
    color:#fff;
    transform:translateY(-8px);
    box-shadow:0 20px 40px rgba(37,99,235,.35);
}

.menu-card i{
    font-size:42px;
    margin-bottom:18px;
}

.menu-card h4{
    font-size:18px;
    font-weight:600;
    margin-bottom:10px;
}

.menu-card p{
    font-size:13px;
    margin:0;
    opacity:.95;
}

/* Footer */

.footer{
    text-align:center;
    margin-top:50px;
    color:#64748b;
    font-size:12px;
    padding-bottom:20px;
}

/* Responsive */

@media(max-width:768px){

.header{
    padding:0 15px;
}

.header h3{
    font-size:17px;
}

.logout-btn{
    padding:8px 12px;
}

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

<div class="container-box">

    <div class="welcome-box">

        <h2>
            Welcome, <%= abean.getA_fname() %>
        </h2>

        <p>
            Manage products, inventory, pricing and monitor your electronic store from one professional dashboard.
        </p>

    </div>

    <div class="card-grid">

        <a href="AddProduct.html" class="menu-card">

            <i class="bi bi-plus-circle-fill"></i>

            <h4>Add Product</h4>

            <p>
                Register new electronic products with complete details.
            </p>

        </a>

        <a href="view1" class="menu-card">

            <i class="bi bi-box-seam-fill"></i>

            <h4>View Products</h4>

            <p>
                Browse, update, delete and manage all available products.
            </p>

        </a>

    </div>

    <div class="footer">

        Copyright 2026 E-Store Management System | Administrator Panel

    </div>

</div>

</body>
</html>