<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="ISO-8859-1">
<title>Product Status</title>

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



/* Status Card */


.status-card{

width:520px;

margin:60px auto;

background:rgba(255,255,255,.92);

backdrop-filter:blur(15px);

border-radius:18px;

padding:35px;

text-align:center;

box-shadow:0 20px 45px rgba(0,0,0,.12);

transition:.3s;

}



.status-card:hover{

transform:translateY(-5px);

}



/* Icon */


.status-icon{

width:80px;

height:80px;

background:linear-gradient(135deg,#10b981,#059669);

color:white;

border-radius:50%;

display:flex;

justify-content:center;

align-items:center;

font-size:36px;

margin:auto;

margin-bottom:20px;

box-shadow:0 10px 25px rgba(16,185,129,.30);

}



.status-card h2{

font-size:22px;

font-weight:700;

color:#1e293b;

margin-bottom:15px;

}



/* Message */


.message{

font-size:13px;

color:#475569;

margin-bottom:20px;

font-weight:500;

}



/* Button Flex */


.button-group{

display:flex;

justify-content:center;

align-items:center;

gap:12px;

margin-top:25px;

}



.action-btn{

width:auto;

min-width:140px;

height:42px;

border:none;

border-radius:10px;

text-decoration:none;

font-size:13px;

font-weight:600;

display:flex;

justify-content:center;

align-items:center;

gap:7px;

transition:.3s;

}



.btn-primary{

background:linear-gradient(135deg,#2563eb,#1d4ed8);

}


.btn-success{

background:linear-gradient(135deg,#10b981,#059669);

}


.btn-danger{

background:linear-gradient(135deg,#ef4444,#dc2626);

}



.action-btn:hover{

color:white;

transform:translateY(-3px);

box-shadow:0 12px 25px rgba(0,0,0,.18);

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


.status-card{

width:92%;

padding:25px;

}


.button-group{

flex-direction:column;

}


.action-btn{

width:100%;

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



<%

String data=(String)request.getAttribute("data");

boolean success=true;

if(data!=null && data.toLowerCase().contains("fail"))
{
    success=false;
}

%>




<div class="status-card">



<div class="status-icon">


<%

if(success)
{

%>

<i class="bi bi-check-circle-fill"></i>

<%

}
else
{

%>

<i class="bi bi-x-circle-fill"></i>

<%

}

%>


</div>




<h2>

Product Operation Completed

</h2>




<div class="alert <%=success ? "alert-success":"alert-danger"%> message">


<%=data%>


</div>





<div class="button-group">


<a href="AddProduct.html" class="btn btn-primary action-btn">

<i class="bi bi-plus-circle-fill"></i>

Add Product

</a>




<a href="view1" class="btn btn-success action-btn">

<i class="bi bi-box-seam-fill"></i>

View Products

</a>




<a href="Logout" class="btn btn-danger action-btn">

<i class="bi bi-box-arrow-right"></i>

Logout

</a>



</div>



</div>




<div class="footer">

Copyright 2026 E-Store Management System | Product Management

</div>



</body>

</html>