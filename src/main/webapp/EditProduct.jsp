<%@page import="com.bean.AdminBean"%>
<%@page import="com.bean.ProductBean"%>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>

<%
AdminBean abean=(AdminBean)session.getAttribute("adminbean");
ProductBean pb=(ProductBean)request.getAttribute("pbean");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="ISO-8859-1">

<title>Edit Product</title>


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



/* Edit Card */


.edit-card{


width:520px;


margin:55px auto;


background:rgba(255,255,255,.92);


backdrop-filter:blur(15px);


border-radius:18px;


padding:35px;


box-shadow:0 20px 45px rgba(0,0,0,.12);


transition:.3s;


}



.edit-card:hover{


transform:translateY(-5px);


}



.icon{


width:80px;


height:80px;


background:linear-gradient(135deg,#2563eb,#7c3aed);


color:white;


border-radius:50%;


display:flex;


justify-content:center;


align-items:center;


font-size:35px;


margin:0 auto 20px;


box-shadow:0 10px 25px rgba(37,99,235,.30);


}



.edit-card h2{


text-align:center;


font-size:22px;


font-weight:700;


color:#1e293b;


margin-bottom:10px;


}



.edit-card p{


text-align:center;


color:#64748b;


font-size:13px;


margin-bottom:30px;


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


border:1px solid #d1d5db;


}



.form-control:focus{


border-color:#2563eb;


box-shadow:0 0 8px rgba(37,99,235,.20);


}



/* Button */


.btn-update{


width:100%;


height:45px;


border:none;


border-radius:10px;


margin-top:20px;


background:linear-gradient(135deg,#2563eb,#7c3aed);


color:white;


font-size:13px;


font-weight:600;


transition:.3s;


}



.btn-update:hover{


transform:translateY(-3px);


box-shadow:0 12px 25px rgba(37,99,235,.30);


}



/* Footer */


.footer{


text-align:center;


margin-top:35px;


color:#64748b;


font-size:12px;


}



/* Responsive */


@media(max-width:600px){


.edit-card{


width:92%;


padding:25px;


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




<div class="edit-card">



<div class="icon">

<i class="bi bi-pencil-square"></i>

</div>




<h2>

Edit Product Details

</h2>



<p>

Welcome <b><%=abean.getA_fname()%></b>, update product information.

</p>




<form action="update" method="post">



<div class="mb-3">


<label class="form-label">

<i class="bi bi-currency-dollar"></i>

Product Price

</label>


<input

type="text"

name="price"

class="form-control"

value="<%=pb.getPprice()%>"

required>


</div>




<div class="mb-3">


<label class="form-label">

<i class="bi bi-boxes"></i>

Product Quantity

</label>



<input

type="text"

name="qty"

class="form-control"

value="<%=pb.getPqty()%>"

required>


</div>




<input

type="hidden"

name="pcode"

value="<%=pb.getPcode()%>">





<button type="submit" class="btn btn-update">

<i class="bi bi-arrow-repeat"></i>

Update Product

</button>



</form>



</div>




<div class="footer">


Copyright 2026 E-Store Management System | Product Management


</div>



</body>

</html>