<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
     <center><h1>
        <%
        String msg=(String)request.getAttribute("msg");
        response.sendError(HttpServletResponse.SC_BAD_REQUEST,msg);
        %>
        <a href="AddProduct.html">Add Product</a>
        <a href="view1">View Product</a>
        <a href="Logout">Logout</a>
     </h1>
</body>
</html>