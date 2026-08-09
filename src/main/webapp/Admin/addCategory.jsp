<%@page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Add Category</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

body{
    background:#f5f5f5;
    overflow-x:hidden;
}

/* Sidebar */

.sidebar{
    background:#dc3545;
    min-height:100vh;
    color:white;
    padding:0;
}

.sidebar h3{
    padding:20px;
    text-align:center;
    border-bottom:1px solid rgba(255,255,255,.2);
    font-weight:bold;
}

.sidebar a{
    display:block;
    color:white;
    text-decoration:none;
    padding:15px 20px;
    transition:.3s;
    font-size:16px;
}

.sidebar a:hover{
    background:#bb2d3b;
    color:white;
    padding-left:30px;
}

.sidebar i{
    margin-right:10px;
}

/* Card */

.card{
    margin-top:50px;
    border:none;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,.2);
}

.card-header{
    background:#dc3545;
    color:white;
    font-size:25px;
    font-weight:bold;
    padding:15px;
}

.btn-danger{
    width:100%;
}

/* Top */

.topbar{
    background:white;
    padding:18px;
    box-shadow:0 2px 10px rgba(0,0,0,.15);
}

.profile{
    font-weight:bold;
    color:#dc3545;
}

</style>

</head>

<body>

<div class="container-fluid">

<div class="row">

<!-- Sidebar -->

<div class="col-lg-2 col-md-3 sidebar">

<img src="../images/logo1.png"
     alt="Logo" width="250px" height="100px">

<a href="./Dashboard.jsp">
<i class="bi bi-speedometer2"></i>
Dashboard
</a>

<a href="addCategory.jsp">
<i class="bi bi-tags-fill"></i>
Categories
</a>

<a href="addFood.jsp">
<i class="bi bi-bag-fill"></i>
Food Items
</a>

<a href="manageOrders.jsp">
<i class="bi bi-cart-fill"></i>
Orders
</a>

<a href="customers.jsp">
<i class="bi bi-people-fill"></i>
Customers
</a>

<a href="deliveryBoyRegister.jsp"><i class="bi bi-scooter"></i>  Delivery Boy Register</a>

<a href="../index.jsp">
<i class="bi bi-box-arrow-right"></i>
Logout
</a>

</div>

<!-- Main Content -->

<div class="col-lg-10 col-md-9">

<div class="topbar d-flex justify-content-between">

<h3>Food Categories</h3>

<div class="profile">

<i class="bi bi-person-circle"></i>

Administrator

</div>

</div>

<div class="container">

<div class="row justify-content-center">

<div class="col-lg-8 col-md-10">

<div class="card">

<div class="card-header text-center">

Add Food Category

</div>

<div class="card-body">

<%
if(request.getParameter("success")!=null){
%>

<div class="alert alert-success">

Category Added Successfully.

</div>

<%
}
%>

<%
if(request.getParameter("error")!=null){
%>

<div class="alert alert-danger">

Failed To Add Category.

</div>

<%
}
%>

<form action="../addCategory" method="post">

<div class="mb-3">

<label class="form-label">

Category Name

</label>

<input
type="text"
class="form-control"
name="categoryName"
placeholder="Enter Category Name"
required>

</div>

<div class="mb-3">

<label class="form-label">

Category Description

</label>

<textarea
class="form-control"
rows="5"
name="categoryDescription"
placeholder="Enter Category Description"></textarea>

</div>

<div class="d-flex gap-2">

    <button
        type="submit"
        class="btn btn-danger">

        <i class="bi bi-plus-circle"></i>
        Add Category

    </button>

    <a href="manageCategory.jsp" 
       class="btn btn-outline-primary  col-6">

        <i class="bi bi-grid-fill"></i>
        Manage Categories

    </a>

</div>
</form>

</div>

</div>

</div>

</div>

</div>

</div>

</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>