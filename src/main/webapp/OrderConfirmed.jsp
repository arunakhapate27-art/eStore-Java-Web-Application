<%@page import="com.bean.ProductBean"%>
<%@page import="com.bean.CustomerBean"%>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>

<%
CustomerBean cb=(CustomerBean)session.getAttribute("CustomerBean");
ProductBean pb=(ProductBean)session.getAttribute("pbean");

int price=Integer.parseInt(pb.getPprice());
int reqty=Integer.parseInt(request.getParameter("reqno"));
String data=(String)request.getAttribute("msg");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="ISO-8859-1">
<title>Purchase Confirmation</title>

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

background:linear-gradient(135deg,#ef4444,#dc2626);

color:white;

padding:9px 18px;

border-radius:10px;

font-size:13px;

font-weight:600;

transition:.3s;

}

.logout-btn:hover{

color:white;

transform:translateY(-3px);

}

/* Confirmation Card */

.card-box{

width:600px;

margin:55px auto;

background:rgba(255,255,255,.92);

backdrop-filter:blur(15px);

border-radius:18px;

padding:35px;

text-align:center;

box-shadow:0 20px 45px rgba(0,0,0,.12);

transition:.3s;

}

.card-box:hover{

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

background:linear-gradient(135deg,#10b981,#059669);

color:white;

font-size:34px;

box-shadow:0 12px 25px rgba(16,185,129,.30);

}

.card-box h2{

font-size:22px;

font-weight:700;

color:#1e293b;

margin-bottom:15px;

}

.info{

font-size:13px;

color:#64748b;

margin-bottom:10px;

font-weight:500;

}

.total{

margin:28px 0;

padding:18px;

border-radius:12px;

background:linear-gradient(135deg,#dcfce7,#bbf7d0);

font-size:22px;

font-weight:700;

color:#047857;

}

/* Buttons */

.button-group{

display:flex;

justify-content:center;

gap:15px;

margin-top:25px;

}

.action-btn{

flex:1;

height:45px;

border:none;

border-radius:10px;

display:flex;

justify-content:center;

align-items:center;

gap:8px;

font-size:13px;

font-weight:600;

transition:.3s;

}

.btn-primary{

background:linear-gradient(135deg,#2563eb,#1d4ed8);

}

.btn-danger{

background:linear-gradient(135deg,#ef4444,#dc2626);

}

.action-btn:hover{

transform:translateY(-3px);

box-shadow:0 12px 25px rgba(0,0,0,.18);

}

/* Footer */

.footer{

text-align:center;

margin-top:30px;

font-size:12px;

color:#64748b;

}

/* Responsive */

@media(max-width:650px){

.card-box{

width:92%;

padding:25px;

}

.button-group{

flex-direction:column;

}

}

</style>

</head>

<body>

<div class="header">

<h3>

<i class="bi bi-shop"></i>

E-Store Customer

</h3>

<a href="logout2" class="logout-btn">

<i class="bi bi-box-arrow-right"></i>

Logout

</a>

</div>

<div class="card-box">

<div class="icon">

<i class="bi bi-check-circle-fill"></i>

</div>

<h2>Order Confirmed</h2>

<p class="info">

Hello <strong><%=cb.getCfname()%></strong>,

</p>

<p class="info">

<%=data%>

</p>

<div class="total">

Total Payable : Rs. <%=price*reqty%>

</div>

<div class="button-group">

<a href="view2" class="btn btn-primary action-btn">

<i class="bi bi-bag-fill"></i>

Continue Shopping

</a>

<a href="logout2" class="btn btn-danger action-btn">

<i class="bi bi-box-arrow-right"></i>

Logout

</a>

</div>

</div>

<div class="footer">

Copyright 2026 E-Store Management System | Purchase Confirmation

</div>

</body>
</html>