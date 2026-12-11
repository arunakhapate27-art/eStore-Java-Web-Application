<%@page import="com.bean.ProductBean"%>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>

<%
ProductBean pb=(ProductBean)session.getAttribute("pbean");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="ISO-8859-1">
<title>Purchase Product</title>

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


/* Card */

.buy-card{

width:720px;

margin:45px auto;

background:rgba(255,255,255,.92);

backdrop-filter:blur(15px);

border-radius:18px;

padding:35px;

box-shadow:0 20px 45px rgba(0,0,0,.12);

transition:.3s;

}

.buy-card:hover{

transform:translateY(-5px);

}


/* Icon */

.icon{

width:80px;

height:80px;

margin:0 auto 20px;

border-radius:50%;

display:flex;

justify-content:center;

align-items:center;

background:linear-gradient(135deg,#10b981,#059669);

color:#fff;

font-size:34px;

box-shadow:0 10px 25px rgba(16,185,129,.30);

}


/* Title */

.buy-card h2{

text-align:center;

font-size:22px;

font-weight:700;

color:#1e293b;

margin-bottom:8px;

}

.buy-card p{

text-align:center;

font-size:13px;

color:#64748b;

margin-bottom:28px;

}


/* Form */

.form-label{

font-size:13px;

font-weight:600;

color:#374151;

}

.form-control{

height:45px;

border-radius:10px;

font-size:13px;

}

.form-control:focus{

border-color:#2563eb;

box-shadow:0 0 8px rgba(37,99,235,.20);

}

.form-control[readonly]{

background:#eef2ff;

}


/* Button */

.btn-buy{

width:100%;

height:45px;

margin-top:20px;

border:none;

border-radius:10px;

background:linear-gradient(135deg,#10b981,#059669);

color:white;

font-size:13px;

font-weight:600;

transition:.3s;

}

.btn-buy:hover{

transform:translateY(-3px);

box-shadow:0 12px 25px rgba(16,185,129,.30);

}


/* Footer */

.footer{

text-align:center;

margin:30px 0;

font-size:12px;

color:#64748b;

}


/* Responsive */

@media(max-width:768px){

.buy-card{

width:92%;

padding:25px;

}

}

</style>

</head>

<body>

<div class="header">

<i class="bi bi-cart-check-fill"></i>

&nbsp;&nbsp;

E-Store Purchase

</div>


<div class="buy-card">

<div class="icon">

<i class="bi bi-bag-check-fill"></i>

</div>

<h2>Purchase Confirmation</h2>

<p>

Review the product information and enter the quantity to complete your purchase.

</p>


<form action="update2" method="post">

<div class="row">

<div class="col-md-6 mb-3">

<label class="form-label">

Product Code

</label>

<input
type="text"
name="pcode"
class="form-control"
value="<%=pb.getPcode()%>"
readonly>

</div>


<div class="col-md-6 mb-3">

<label class="form-label">

Product Name

</label>

<input
type="text"
name="pname"
class="form-control"
value="<%=pb.getPname()%>"
readonly>

</div>


<div class="col-md-6 mb-3">

<label class="form-label">

Company

</label>

<input
type="text"
name="pcompany"
class="form-control"
value="<%=pb.getPcompany()%>"
readonly>

</div>


<div class="col-md-6 mb-3">

<label class="form-label">

Price

</label>

<input
type="text"
name="pprice"
class="form-control"
value="<%=pb.getPprice()%>"
readonly>

</div>


<div class="col-md-6 mb-3">

<label class="form-label">

Available Quantity

</label>

<input
type="text"
name="pqty"
class="form-control"
value="<%=pb.getPqty()%>"
readonly>

</div>


<div class="col-md-6 mb-3">

<label class="form-label">

Purchase Quantity

</label>

<input
type="number"
name="reqno"
class="form-control"
placeholder="Enter quantity"
min="1"
required>

</div>

</div>


<button type="submit" class="btn btn-buy">

<i class="bi bi-cart-check-fill"></i>

Confirm Purchase

</button>

</form>

</div>


<div class="footer">

Copyright 2026 E-Store Management System | Customer Purchase

</div>

</body>
</html>