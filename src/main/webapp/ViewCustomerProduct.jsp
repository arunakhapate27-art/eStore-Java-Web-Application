<%@ page import="com.bean.CustomerBean"%>
<%@ page import="com.bean.ProductBean"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="java.util.Iterator"%>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>

<%
CustomerBean cb=(CustomerBean)session.getAttribute("CustomerBean");
ArrayList<ProductBean> al=(ArrayList<ProductBean>)session.getAttribute("list");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="ISO-8859-1">
<title>Available Products</title>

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

    color:white;

    display:flex;

    justify-content:space-between;

    align-items:center;

    padding:0 35px;

    box-shadow:0 5px 18px rgba(0,0,0,.18);

}

.header h3{

    margin:0;

    font-size:20px;

    font-weight:600;

}

.logout-btn{

    text-decoration:none;

    color:white;

    background:linear-gradient(135deg,#ef4444,#dc2626);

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


/* Container */

.container-box{

    width:92%;

    max-width:1200px;

    margin:35px auto;

}


/* Welcome Card */

.welcome-box{

    background:rgba(255,255,255,.92);

    backdrop-filter:blur(15px);

    padding:25px;

    border-radius:18px;

    box-shadow:0 15px 35px rgba(0,0,0,.10);

    margin-bottom:30px;

}

.welcome-box h2{

    font-size:22px;

    font-weight:700;

    color:#1e293b;

}

.welcome-box p{

    color:#64748b;

    margin-top:8px;

}


/* Table Card */

.table-card{

    background:white;

    border-radius:18px;

    overflow:hidden;

    box-shadow:0 15px 35px rgba(0,0,0,.10);

}


/* Table */

table{

    width:100%;

    border-collapse:collapse;

}

th{

    background:linear-gradient(135deg,#2563eb,#7c3aed);

    color:white;

    padding:14px;

    text-align:center;

    font-size:13px;

    font-weight:600;

}

td{

    padding:13px;

    text-align:center;

    border-bottom:1px solid #e5e7eb;

    color:#334155;

    font-size:13px;

}

tr:hover{

    background:#f8fafc;

}


/* Buy Button */

.buy-btn{

    text-decoration:none;

    display:inline-flex;

    align-items:center;

    gap:6px;

    color:white;

    background:linear-gradient(135deg,#10b981,#059669);

    padding:8px 16px;

    border-radius:8px;

    font-size:12px;

    font-weight:600;

    transition:.3s;

}

.buy-btn:hover{

    color:white;

    transform:translateY(-3px);

    box-shadow:0 10px 20px rgba(16,185,129,.30);

}


/* Footer */

.footer{

    text-align:center;

    margin-top:35px;

    color:#64748b;

    font-size:12px;

}


/* Responsive */

@media(max-width:768px){

.table-card{

    overflow-x:auto;

}

.header{

    padding:0 15px;

}

.header h3{

    font-size:17px;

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

<div class="container-box">

<div class="welcome-box">

<h2>

Welcome, <%=cb.getCfname()%>

</h2>

<p>

Browse available products and purchase your favourite items.

</p>

</div>

<div class="table-card">

<table>

<tr>

<th>Product Code</th>

<th>Product Name</th>

<th>Company</th>

<th>Price</th>

<th>Available Qty</th>

<th>Purchase</th>

</tr>

<%
Iterator<ProductBean> itr=al.iterator();

while(itr.hasNext()){

ProductBean pb=itr.next();
%>

<tr>

<td><%=pb.getPcode()%></td>

<td><%=pb.getPname()%></td>

<td><%=pb.getPcompany()%></td>

<td>Rs. <%=pb.getPprice()%></td>

<td><%=pb.getPqty()%></td>

<td>

<a href="buy?pcode=<%=pb.getPcode()%>" class="buy-btn">

<i class="bi bi-cart-fill"></i>

Buy Now

</a>

</td>

</tr>

<%
}
%>

</table>

</div>

<div class="footer">

Copyright 2026 E-Store Management System | Customer Portal

</div>

</div>

</body>
</html>