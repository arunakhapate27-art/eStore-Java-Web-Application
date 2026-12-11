<%@ page import="com.bean.CustomerBean"%>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>


<%
CustomerBean cb=(CustomerBean)session.getAttribute("CustomerBean");
%>


<!DOCTYPE html>
<html>

<head>

<meta charset="ISO-8859-1">

<title>Customer Dashboard</title>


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



/* Container */


.container-box{


width:90%;


max-width:1100px;


margin:45px auto;


}



/* Welcome Card */


.welcome-card{


background:rgba(255,255,255,.92);


backdrop-filter:blur(15px);


padding:35px;


border-radius:18px;


box-shadow:0 20px 45px rgba(0,0,0,.12);


text-align:center;


margin-bottom:40px;


transition:.3s;


}



.welcome-card:hover{


transform:translateY(-5px);


}



/* Avatar */


.avatar{


width:85px;


height:85px;


margin:auto;


border-radius:50%;


background:linear-gradient(135deg,#2563eb,#7c3aed);


color:white;


display:flex;


justify-content:center;


align-items:center;


font-size:38px;


margin-bottom:20px;


box-shadow:0 10px 25px rgba(37,99,235,.30);


}



.welcome-card h2{


font-size:22px;


font-weight:700;


color:#1e293b;


}



.welcome-card p{


color:#64748b;


font-size:13px;


margin-top:10px;


}



/* Product Card */


.card-grid{


display:flex;


justify-content:center;


}




.menu-card{


width:330px;


text-decoration:none;


background:rgba(255,255,255,.92);


color:#1e293b;


border-radius:18px;


padding:35px;


text-align:center;


box-shadow:0 15px 35px rgba(0,0,0,.10);


transition:.3s;


}



.menu-card:hover{


transform:translateY(-8px);


color:#2563eb;


box-shadow:0 20px 40px rgba(0,0,0,.18);


}



.menu-card i{


font-size:42px;


color:#2563eb;


margin-bottom:15px;


}



.menu-card h4{


font-size:18px;


font-weight:600;


margin-bottom:10px;


}



.menu-card p{


color:#64748b;


font-size:13px;


}



/* Footer */


.footer{


text-align:center;


margin-top:50px;


color:#64748b;


font-size:12px;


}



/* Responsive */


@media(max-width:600px){


.header{


padding:0 15px;


}



.header h3{


font-size:17px;


}



.menu-card{


width:90%;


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



<div class="welcome-card">



<div class="avatar">

<i class="bi bi-person-circle"></i>

</div>




<h2>

Welcome, <%=cb.getCfname()%>

</h2>



<p>

Explore products, check availability and purchase items from E-Store.

</p>



</div>




<div class="card-grid">



<a href="view2" class="menu-card">



<i class="bi bi-bag-check-fill"></i>



<h4>

View Products

</h4>



<p>

Browse available products and purchase your favourite items easily.

</p>



</a>



</div>



</div>




<div class="footer">


Copyright 2026 E-Store Management System | Customer Portal


</div>



</body>

</html>