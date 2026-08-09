<%@page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@page import="dao.CategoryDAO"%>
<%@page import="model.Category"%>
<%@page import="java.util.List"%>

<%
CategoryDAO dao = new CategoryDAO();
List<Category> categories = dao.getAllCategories();
%>
<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Add Food Item</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

body{
    background:#f4f6f9;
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
}

.sidebar a{
    display:block;
    color:white;
    text-decoration:none;
    padding:15px 20px;
    transition:.3s;
}

.sidebar a:hover{
    background:#bb2d3b;
    padding-left:30px;
    color:white;
}

.sidebar i{
    margin-right:10px;
}

/* Card */

.card{

    border:none;
    border-radius:15px;
    box-shadow:0 10px 20px rgba(0,0,0,.15);

}

.card-header{

    background:#dc3545;
    color:white;
    font-size:25px;
    font-weight:bold;

}

.btn-danger{

    width:100%;
    font-size:18px;

}

.form-label{

    font-weight:bold;

}
/* Top */

.topbar{
    background:white;
    padding:18px;
    box-shadow:0 2px 10px rgba(0,0,0,.15);
    margin-top:-50px;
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

<div class="col-lg-2 sidebar">

<img src="../images/logo1.png"
     alt="Logo" width="250px" height="100px">

<a href="Dashboard.jsp">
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

<!-- Content -->

<div class="col-lg-10">

<div class="topbar d-flex justify-content-between">

<h3>Food Items</h3>

<div class="profile">

<i class="bi bi-person-circle"></i>

Administrator

</div>

</div>

<div class="container py-5">

<div class="row justify-content-center">

<div class="col-lg-8">

<div class="card">

<div class="card-header text-center">

<i class="bi bi-plus-circle-fill"></i>

Add Food Item

</div>

<div class="card-body">

<form action="../addFood" method="post" enctype="multipart/form-data">

<div class="mb-3">

<label class="form-label">

Category

</label>

<select class="form-select" name="categoryId" required>

    <option value="">Select Category</option>

    <%
    for(Category c : categories){
    %>

    <option value="<%=c.getCategoryId()%>">

        <%=c.getCategoryName()%>

    </option>

    <%
    }
    %>

</select>

</div>

<div class="mb-3">

<label class="form-label">

Food Name

</label>

<input
type="text"
class="form-control"
name="foodName"
placeholder="Enter Food Name"
required>

</div>

<div class="mb-3">

<label class="form-label">

Description

</label>

<textarea
class="form-control"
rows="4"
name="description"
placeholder="Enter Food Description"
required></textarea>

</div>

<div class="row">

<div class="col-md-6">

<div class="mb-3">

<label class="form-label">

Price (₹)

</label>

<input
type="number"
class="form-control"
name="price"
step="0.01"
required>

</div>

</div>

<div class="col-md-6">

<div class="mb-3">

<label class="form-label">

Availability

</label>

<select
class="form-select"
name="availability"
required>

<option value="Available">

Available

</option>

<option value="Out Of Stock">

Out Of Stock

</option>

</select>

</div>

</div>

</div>

<div class="mb-4">

<label class="form-label">

Food Image

</label>

<input
type="file"
class="form-control"
name="image"
accept="image/*"
required>

</div>

<div class="d-flex gap-2">

    <!-- Add Food Button -->
    <button type="submit" class="btn btn-danger">
        <i class="bi bi-cloud-upload-fill"></i>
        Add Food Item
    </button>

    <!-- Manage Food Button -->
    <a href="manageFood.jsp" class="btn btn-primary col-6">
        <i class="bi bi-pencil-square"></i>
        Manage Food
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