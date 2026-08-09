<%@page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@page import="java.util.List"%>
<%@page import="dao.FoodDAO"%>
<%@page import="model.Food"%>

<%
FoodDAO dao = new FoodDAO();
List<Food> foodList = dao.getAllFoods();
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Manage Food</title>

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
}

.sidebar h3{
    color:#fff;
    text-align:center;
    padding:20px;
    border-bottom:1px solid rgba(255,255,255,.2);
}

.sidebar a{
    display:block;
    color:#fff;
    text-decoration:none;
    padding:15px 20px;
    transition:.3s;
}

.sidebar a:hover{
    background:#bb2d3b;
    padding-left:28px;
}

.sidebar i{
    margin-right:10px;
}

/* Card */

.card{
    border:none;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,.15);
}

.card-header{
    background:#dc3545;
    color:#fff;
    font-size:24px;
    font-weight:bold;
}

.table th{
    background:#dc3545;
    color:#fff;
    text-align:center;
}

.table td{
    vertical-align:middle;
}

.food-img{
    width:80px;
    height:80px;
    border-radius:10px;
    object-fit:cover;
}
/* Top */

.topbar{
    background:white;
    padding:18px;
    box-shadow:0 2px 10px rgba(0,0,0,.15);
    margin-top:-10px;
    margin-bottom:30px;
 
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

<!-- Sidebar -->

<div class="col-lg-2 sidebar p-0">

<img src="../images/logo1.png"
     alt="Logo" width="250px" height="100px">

<a href="Dashboard.jsp"><i class="bi bi-speedometer2"></i> Dashboard</a>

<a href="addCategory.jsp"><i class="bi bi-tags-fill"></i> Categories</a>

<a href="addFood.jsp"><i class="bi bi-bag-fill"></i> Food Items</a>

<a href="manageOrders.jsp"><i class="bi bi-cart-fill"></i> Orders</a>

<a href="customers.jsp"><i class="bi bi-people-fill"></i> Customers</a>

<a href="deliveryBoyRegister.jsp"><i class="bi bi-scooter"></i>  Delivery Boy Register</a>

<a href="../index.jsp"><i class="bi bi-box-arrow-right"></i> Logout</a>

</div>


<!-- Content -->

<div class="col-lg-10 p-4">



<div class="card">

<div class="topbar d-flex justify-content-between">

<h3>Manage Food</h3>

<div class="profile">

<i class="bi bi-person-circle"></i>

Administrator

</div>

</div>

<div class="card-body">

<%
if(request.getParameter("delete")!=null){
%>

<div class="alert alert-success">

Food Deleted Successfully.

</div>

<%
}
%>

<%
if(request.getParameter("update")!=null){
%>

<div class="alert alert-success">

Food Updated Successfully.

</div>

<%
}
%>

<div class="table-responsive">

<table class="table table-bordered table-hover">

<thead>

<tr>

<th>ID</th>

<th>Image</th>

<th>Food Name</th>

<th>Category</th>

<th>Description</th>

<th>Price</th>

<th>Availability</th>

<th width="180">Action</th>

</tr>

</thead>

<tbody>

<%

for(Food food : foodList){

%>

<tr>

<td class="text-center">

<%=food.getFoodId()%>

</td>

<td class="text-center">

<img
src="../images/<%=food.getImage()%>"
class="food-img">

</td>

<td>

<%=food.getFoodName()%>

</td>

<td>

<%=food.getCategoryName()%>

</td>

<td>

<%=food.getDescription()%>

</td>

<td>

&#8377;
<%=food.getPrice()%>

</td>

<td>

<%

if(food.getAvailability().equals("Available")){

%>

<span class="badge bg-success">

Available

</span>

<%

}else{

%>

<span class="badge bg-danger">

Out Of Stock

</span>

<%

}

%>

</td>

<td class="text-center">

<a href="editFood.jsp?id=<%=food.getFoodId()%>"
class="btn btn-warning btn-sm">

<i class="bi bi-pencil-square"></i>
Edit

</a>

</a>

<a href="../deleteFood?id=<%=food.getFoodId()%>"
class="btn btn-danger btn-sm"
onclick="return confirm('Are you sure you want to delete this food?')">

<i class="bi bi-trash"></i>
Delete

</a>
</td>

</tr>

<%

}

%>

</tbody>

</table>

</div>

</div>

</div>

</div>

</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>