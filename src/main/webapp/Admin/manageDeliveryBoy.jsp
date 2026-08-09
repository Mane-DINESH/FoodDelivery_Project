<%@page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@page import="java.util.List"%>
<%@page import="dao.DeliveryBoyDAO"%>
<%@page import="model.DeliveryBoy"%>

<%
DeliveryBoyDAO dao = new DeliveryBoyDAO();
List<DeliveryBoy> list = dao.getAllDeliveryBoys();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Delivery Boys</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

body{
    background:#f5f5f5;
}

/* Sidebar */

.sidebar{
    position:fixed;
    left:0;
    top:0;
    width:250px;
    height:100vh;
    background:#dc3545;
}

.sidebar h3{
    color:white;
    text-align:center;
    padding:20px;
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

/* Main */

.main{
    margin-left:250px;
    padding:30px;
}

.card{
    border:none;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,.15);
}

.table th{
    background:#dc3545;
    color:white;
    text-align:center;
}

.table td{
    vertical-align:middle;
    text-align:center;
}

.form-control,
.form-select{
    min-width:150px;
}


/* Top */

.topbar{
    background:white;
    padding:18px;
    box-shadow:0 2px 10px rgba(0,0,0,.15);
    margin-top:-30px;
    margin-bottom:30px;
}

.profile{
    font-weight:bold;
    color:#dc3545;
}
</style>

</head>

<body>

<!-- Sidebar -->

<div class="sidebar">

<img src="${pageContext.request.contextPath}/images/logo1.png"
     alt="Logo" width="250px" height="100px">
<!-- <h3>FoodExpress</h3> -->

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

<a href="manageDeliveryBoy.jsp">
<i class="bi bi-bicycle"></i>
Delivery Boys
</a>

<a href="../index.jsp">
<i class="bi bi-box-arrow-right"></i>
Logout
</a>

</div>

<!-- Main -->

<div class="main">

<div class="topbar d-flex justify-content-between">

<h3>Manage Delivery Boys</h3>

<div class="profile">

<i class="bi bi-person-circle"></i>

Administrator

</div>

</div>

<div class="card">

<div class="card-body table-responsive">

<table class="table table-bordered table-hover">

<thead>

<tr>

<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Mobile</th>
<th>Address</th>
<th>Vehicle</th>
<th>Vehicle No</th>
<th>License</th>
<th>Status</th>
<th>Action</th>

</tr>

</thead>

<tbody>

<%
for(DeliveryBoy d:list){
%>

<form action="../UpdateDeliveryBoyServlet" method="post">

<input type="hidden"
name="deliveryBoyId"
value="<%=d.getDeliveryBoyId()%>">

<tr>

<td>

<%=d.getDeliveryBoyId()%>

</td>

<td>

<input
type="text"
name="fullName"
class="form-control editField"
value="<%=d.getFullName()%>"
disabled>

</td>

<td>

<input
type="email"
name="email"
class="form-control editField"
value="<%=d.getEmail()%>"
disabled>

</td>

<td>

<input
type="text"
name="mobile"
class="form-control editField"
value="<%=d.getMobile()%>"
disabled>

</td>

<td>

<input
type="text"
name="address"
class="form-control editField"
value="<%=d.getAddress()%>"
disabled>

</td>

<td>

<select
name="vehicleType"
class="form-select editField"
disabled>

<option
<%=d.getVehicleType().equals("Bike")?"selected":""%>>
Bike
</option>

<option
<%=d.getVehicleType().equals("Scooter")?"selected":""%>>
Scooter
</option>

<option
<%=d.getVehicleType().equals("Bicycle")?"selected":""%>>
Bicycle
</option>

</select>

</td>

<td>

<input
type="text"
name="vehicleNumber"
class="form-control editField"
value="<%=d.getVehicleNumber()%>"
disabled>

</td>

<td>

<input
type="text"
name="licenseNumber"
class="form-control editField"
value="<%=d.getLicenseNumber()%>"
disabled>

</td>

<td>

<select
name="status"
class="form-select editField"
disabled>

<option value="Available"
<%="Available".equals(d.getStatus()) ? "selected" : ""%>>
Available
</option>

<option value="Busy"
<%="Busy".equals(d.getStatus()) ? "selected" : ""%>>
Busy
</option>

<option value="Inactive"
<%="Inactive".equals(d.getStatus()) ? "selected" : ""%>>
Inactive
</option>

</select>

</td>

<td>

<button
type="button"
class="btn btn-warning btn-sm editBtn">

<i class="bi bi-pencil-fill"></i>

Update

</button>

<button
type="submit"
class="btn btn-success btn-sm saveBtn d-none">

<i class="bi bi-check-circle-fill"></i>

Save

</button>

<a
href="../DeleteDeliveryBoyServlet?id=<%=d.getDeliveryBoyId()%>"
class="btn btn-danger btn-sm"
onclick="return confirm('Delete this delivery boy?')">

<i class="bi bi-trash-fill"></i>

Delete

</a>

</td>

</tr>

</form>

<%
}
%>

</tbody>

</table>

</div>

</div>

</div>

<script>

document.querySelectorAll(".editBtn").forEach(function(btn){

btn.addEventListener("click",function(){

let row=btn.closest("tr");

row.querySelectorAll(".editField").forEach(function(field){

field.disabled=false;

});

row.querySelector(".saveBtn").classList.remove("d-none");

btn.classList.add("d-none");

});

});

</script>

</body>
</html>