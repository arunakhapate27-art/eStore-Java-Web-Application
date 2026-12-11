<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<%
String data=(String)session.getAttribute("msg");

boolean success=false;

if(data!=null && (data.toLowerCase().contains("success")
        || data.toLowerCase().contains("added")
        || data.toLowerCase().contains("updated")
        || data.toLowerCase().contains("deleted")))
{
    success=true;
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="ISO-8859-1">
<title>Inventory Management</title>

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

.message-card{

    width:560px;

    margin:60px auto;

    background:rgba(255,255,255,.92);

    backdrop-filter:blur(15px);

    border-radius:18px;

    padding:35px;

    text-align:center;

    box-shadow:0 20px 45px rgba(0,0,0,.12);

    transition:.35s;

}

.message-card:hover{

    transform:translateY(-5px);

}


/* Status Icon */

.icon{

    width:80px;

    height:80px;

    margin:auto;

    margin-bottom:20px;

    border-radius:50%;

    display:flex;

    justify-content:center;

    align-items:center;

    color:#fff;

    font-size:34px;

    background:<%=success?
    "linear-gradient(135deg,#10b981,#059669)"
    :
    "linear-gradient(135deg,#ef4444,#dc2626)"%>;

    box-shadow:0 12px 25px rgba(0,0,0,.18);

}


/* Title */

h2{

    font-size:22px;

    font-weight:700;

    color:#1e293b;

    margin-bottom:18px;

}


/* Alert */

.status-message{

    font-size:13px;

    font-weight:500;

    padding:14px;

    border-radius:10px;

}


/* Buttons */

.button-group{

    display:flex;

    justify-content:center;

    gap:12px;

    margin-top:25px;

    flex-wrap:wrap;

}

.action-btn{

    min-width:150px;

    height:44px;

    display:flex;

    justify-content:center;

    align-items:center;

    gap:8px;

    border:none;

    border-radius:10px;

    font-size:13px;

    font-weight:600;

    letter-spacing:.3px;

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

@media(max-width:650px){

.message-card{

    width:92%;

    padding:25px;

}

.button-group{

    flex-direction:column;

}

.action-btn{

    width:100%;

}

}

</style>

</head>

<body>

<div class="header">

<i class="bi bi-shop"></i>

&nbsp;&nbsp;

E-Store Administration

</div>

<div class="message-card">

<div class="icon">

<%
if(success){
%>

<i class="bi bi-check-circle-fill"></i>

<%
}else{
%>

<i class="bi bi-exclamation-triangle-fill"></i>

<%
}
%>

</div>

<h2>

Inventory Update Status

</h2>

<div class="alert <%=success?"alert-success":"alert-danger"%> status-message shadow-sm">

<i class="bi <%=success?"bi-check-circle-fill":"bi-exclamation-triangle-fill"%>"></i>

&nbsp;

<strong>

<%=success?"Operation Completed : ":"Operation Failed : "%>

</strong>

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

Copyright 2026 E-Store Management System | Inventory Administration Portal

</div>

</body>
</html>