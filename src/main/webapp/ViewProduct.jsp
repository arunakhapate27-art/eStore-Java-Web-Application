<%@page import="java.util.ArrayList"%>
<%@page import="java.util.Iterator"%>
<%@page import="com.bean.ProductBean"%>
<%@page import="com.bean.AdminBean"%>

<%@ page language="java"
contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>

<%
AdminBean abean=(AdminBean)session.getAttribute("adminbean");
ArrayList<ProductBean> al=(ArrayList<ProductBean>)session.getAttribute("list");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="ISO-8859-1">
<title>Product Management</title>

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

.header{
height:68px;
background:linear-gradient(90deg,#0f172a,#2563eb,#7c3aed);
display:flex;
justify-content:space-between;
align-items:center;
padding:0 35px;
color:white;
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

.container-box{
width:92%;
max-width:1200px;
margin:35px auto;
}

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
margin:8px 0 0;
font-size:13px;
}

.table-card{
background:white;
border-radius:18px;
overflow:hidden;
box-shadow:0 15px 35px rgba(0,0,0,.10);
}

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
color:#334155;
border-bottom:1px solid #e5e7eb;
font-size:13px;
}

tr:hover{
background:#f8fafc;
}

.action-btn{
text-decoration:none;
color:white;
padding:7px 14px;
border-radius:8px;
font-size:12px;
font-weight:600;
display:inline-flex;
align-items:center;
gap:5px;
transition:.3s;
}

.edit{
background:linear-gradient(135deg,#2563eb,#1d4ed8);
}

.delete{
background:linear-gradient(135deg,#ef4444,#dc2626);
}

.action-btn:hover{
color:white;
transform:translateY(-3px);
box-shadow:0 8px 18px rgba(0,0,0,.20);
}

.footer{
text-align:center;
margin-top:35px;
color:#64748b;
font-size:12px;
padding-bottom:20px;
}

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

Welcome, <%=abean.getA_fname()%>

</h2>

<p>

Manage, update and remove products from your electronic store inventory.

</p>

</div>

<div class="table-card">

<table>

<tr>

<th>Product Code</th>
<th>Product Name</th>
<th>Company</th>
<th>Price</th>
<th>Quantity</th>
<th>Stock Status</th>
<th>Edit</th>
<th>Delete</th>

</tr>
<%

Iterator<ProductBean> i = al.iterator();

while(i.hasNext())
{

ProductBean pb = i.next();

int qty = Integer.parseInt(pb.getPqty());

%>

<tr>

<td><%=pb.getPcode()%></td>

<td><%=pb.getPname()%></td>

<td><%=pb.getPcompany()%></td>

<td>Rs. <%=pb.getPprice()%></td>

<td><%=qty%></td>

<td>

<%

if(qty==0)
{

%>

<span class="badge bg-danger">

<i class="bi bi-x-circle-fill"></i>

Out of Stock

</span>

<%

}

else if(qty<=5)
{

%>

<span class="badge bg-warning text-dark">

<i class="bi bi-exclamation-triangle-fill"></i>

Low Stock

</span>

<%

}

else

{

%>

<span class="badge bg-success">

<i class="bi bi-check-circle-fill"></i>

In Stock

</span>

<%

}

%>

</td>

<td>

<a href="edit?pcode=<%=pb.getPcode()%>" class="action-btn edit">

<i class="bi bi-pencil-square"></i>

Edit

</a>

</td>

<td>

<a href="delete?pcode=<%=pb.getPcode()%>"
class="action-btn delete"
onclick="return confirm('Are you sure you want to delete this product?');">

<i class="bi bi-trash"></i>

Delete

</a>

</td>

</tr>

<%

}

%>
</table>

</div>

</div>

<div class="footer">

Copyright © 2026 E-Store Management System | Product Inventory

</div>

</body>

</html>