<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    
    <%
String admin = (String)session.getAttribute("adminName");

if(admin == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<%@page import="java.util.List"%>
<%@page import="dao.OrderDAO"%>
<%@page import="model.Order"%>

<%
OrderDAO dao = new OrderDAO();
List<Order> orderList = dao.getAllOrders();
%>
<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>FoodExpress Admin Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

body{
    background:#f4f6f9;
    font-family:Arial,Helvetica,sans-serif;
}

/* Sidebar */

.sidebar{
    background:#dc3545;
    min-height:100vh;
    color:white;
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
}

.sidebar i{
    margin-right:10px;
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

/* Cards */

.card-box{

    border:none;
    border-radius:15px;
    color:white;
    transition:.4s;
    cursor:pointer;

}

.card-box:hover{

    transform:translateY(-8px);

}

.card-box i{

    font-size:45px;

}

.bg1{
    background:#0d6efd;
}

.bg2{
    background:#198754;
}

.bg3{
    background:#ffc107;
    color:black;
}

.bg4{
    background:#dc3545;
}

/* Action Cards */

.action{

    transition:.3s;
    cursor:pointer;

}

.action:hover{

    transform:scale(1.05);

}

.table-card{

    border:none;
    border-radius:15px;

}

</style>

</head>

<body>

<div class="container-fluid">

<div class="row">

<!-- Sidebar -->

<div class="col-lg-2 sidebar p-0">

<img src="../images/logo1.png"
     alt="Logo" width="250px" height="100px">

<a href="#"><i class="bi bi-speedometer2"></i> Dashboard</a>

<a href="addCategory.jsp"><i class="bi bi-tags-fill"></i> Categories</a>

<a href="addFood.jsp"><i class="bi bi-bag-fill"></i> Food Items</a>

<a href="manageOrders.jsp"><i class="bi bi-cart-fill"></i> Orders</a>

<a href="customers.jsp"><i class="bi bi-people-fill"></i> Customers</a>

<a href="deliveryBoyRegister.jsp"><i class="bi bi-scooter"></i>  Delivery Boy Register</a>

<a href="../index.jsp"><i class="bi bi-box-arrow-right"></i> Logout</a>

</div>

<!-- Main -->

<div class="col-lg-10 p-0">

<div class="topbar d-flex justify-content-between">

<h3>Admin Dashboard</h3>

<div class="profile">

<i class="bi bi-person-circle"></i>

Administrator

</div>

</div>

<div class="container mt-4">

<!-- Dashboard Cards -->

<div class="row g-4">

<div class="col-lg-3 col-md-6">

<div class="card card-box bg1">

<div class="card-body">

<div class="d-flex justify-content-between">

<div>

<h2>120</h2>

<p>Total Food</p>

</div>

<i class="bi bi-bag-fill"></i>

</div>

</div>

</div>

</div>

<div class="col-lg-3 col-md-6">

<div class="card card-box bg2">

<div class="card-body">

<div class="d-flex justify-content-between">

<div>

<h2>540</h2>

<p>Total Orders</p>

</div>

<i class="bi bi-cart-check-fill"></i>

</div>

</div>

</div>

</div>

<div class="col-lg-3 col-md-6">

<div class="card card-box bg3">

<div class="card-body">

<div class="d-flex justify-content-between">

<div>

<h2>350</h2>

<p>Customers</p>

</div>

<i class="bi bi-people-fill"></i>

</div>

</div>

</div>

</div>

<div class="col-lg-3 col-md-6">

<div class="card card-box bg4">

<div class="card-body">

<div class="d-flex justify-content-between">

<div>

<h2>₹1,25,000</h2>

<p>Revenue</p>

</div>

<i class="bi bi-currency-rupee"></i>

</div>

</div>

</div>

</div>

</div>

<!-- Quick Actions -->

<h4 class="mt-5 mb-3">

Quick Actions

</h4>

<div class="row g-4">

<div class="col-md-3">

<a href="addFood.jsp" class="text-decoration-none">

<div class="card action text-center p-4">

<h1>🍕</h1>

<h5>Add Food</h5>

</div>

</a>

</div>

<div class="col-md-3">

<a href="manageFood.jsp" class="text-decoration-none">

<div class="card action text-center p-4">

<h1>🍔</h1>

<h5>Manage Food</h5>

</div>

</a>

</div>

<div class="col-md-3">

<a href="manageOrders.jsp" class="text-decoration-none">

<div class="card action text-center p-4">

<h1>📦</h1>

<h5>Orders</h5>

</div>

</a>

</div>

<div class="col-md-3">

<a href="customers.jsp" class="text-decoration-none">

<div class="card action text-center p-4">

<h1>👥</h1>

<h5>Customers</h5>

</div>

</a>

</div>

</div>

<!-- Recent Orders -->

<div class="card-body mt-5">

<div class="table-responsive">

<table class="table table-hover">

<thead class="table-danger">

<tr>

<!-- <th>Order ID</th> -->

<th>Customer</th>

<th>Amount</th>

<th>Status</th>

</tr>

</thead>

<tbody>

<%
if(orderList!=null && !orderList.isEmpty()){

    for(Order order : orderList){
%>

<tr>

<%-- <td>

#<%=order.getOrderId()%>

</td> --%>

<td>

<%=order.getCustomerName()%>

</td>

<td>

&#8377; <%=String.format("%.2f",order.getTotalAmount())%>

</td>

<td>

<%
String status = order.getOrderStatus();

if(status.equals("Placed")){
%>

<span class="badge bg-secondary">

Placed

</span>

<%
}else if(status.equals("Preparing")){
%>

<span class="badge bg-warning text-dark">

Preparing

</span>

<%
}else if(status.equals("Out For Delivery")){
%>

<span class="badge bg-primary">

Out For Delivery

</span>

<%
}else if(status.equals("Delivered")){
%>

<span class="badge bg-success">

Delivered

</span>

<%
}else{
%>

<span class="badge bg-danger">

Cancelled

</span>

<%
}
%>

</td>

</tr>

<%
    }
}else{
%>

<tr>

<td colspan="4" class="text-center text-muted">

No Orders Found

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