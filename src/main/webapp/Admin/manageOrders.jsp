<%@page import="java.util.List"%>
<%@page import="dao.OrderDAO"%>
<%@page import="dao.DeliveryBoyDAO"%>
<%@page import="model.Order"%>
<%@page import="model.DeliveryBoy"%>

<%
OrderDAO orderDAO = new OrderDAO();
List<Order> orderList = orderDAO.getAllOrders();

DeliveryBoyDAO deliveryBoyDAO = new DeliveryBoyDAO();
List<DeliveryBoy> deliveryBoyList = deliveryBoyDAO.getAllDeliveryBoys();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Orders</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial,sans-serif;
}

body{
background:#f5f5f5;
}

/* Sidebar */

.sidebar{
position:fixed;
left:0;
top:0;
width:260px;
height:100vh;
background:#dc3545;
overflow:auto;
}

.sidebar h3{
color:white;
text-align:center;
padding:20px 0;
border-bottom:1px solid rgba(255,255,255,.2);
}

.sidebar a{
display:block;
padding:15px 20px;
color:white;
text-decoration:none;
transition:.3s;
}

.sidebar a:hover{
background:#bb2d3b;
padding-left:30px;
}

.sidebar i{
margin-right:10px;
}

/* Main */

.main{
margin-left:260px;
padding:30px;
}

.page-title{
font-size:30px;
font-weight:bold;
color:#dc3545;
margin-bottom:25px;
}

.card{
border:none;
border-radius:12px;
box-shadow:0 5px 15px rgba(0,0,0,.15);
}

.table th{
background:#dc3545;
color:white;
text-align:center;
vertical-align:middle;
}

.table td{
vertical-align:middle;
text-align:center;
}

.address{
min-width:220px;
text-align:left;
}

.items{
min-width:220px;
text-align:left;
}

.statusSelect,
.deliverySelect{
min-width:180px;
}

/* Top */

.topbar{
    background:white;
    padding:18px;
    box-shadow:0 2px 10px rgba(0,0,0,.15);
    margin-top:-20px;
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

<img src="../images/logo1.png"
     alt="Logo" width="250px" height="100px">

<a href="Dashboard.jsp">
<i class="bi bi-speedometer2"></i> Dashboard
</a>

<a href="addCategory.jsp">
<i class="bi bi-tags-fill"></i> Categories
</a>

<a href="addFood.jsp">
<i class="bi bi-bag-fill"></i> Food Items
</a>

<a href="manageOrders.jsp">
<i class="bi bi-cart-fill"></i> Orders
</a>

<a href="customers.jsp">
<i class="bi bi-people-fill"></i> Customers
</a>
<a href="deliveryBoyRegister.jsp"><i class="bi bi-scooter"></i>  Delivery Boy Register</a>

<a href="../index.jsp">
<i class="bi bi-box-arrow-right"></i> Logout
</a>

</div>

<!-- Main -->

<div class="main">
<div class="topbar d-flex justify-content-between mb-5">

<h3>Manage Orders</h3>

<div class="profile">

<i class="bi bi-person-circle"></i>

Administrator

</div>

</div>

<!-- <div class="page-title">
<i class="bi bi-bag-check-fill"></i> Manage Orders
</div>
 -->
<div class="card">

<div class="card-body table-responsive">

<table class="table table-bordered table-hover">

<thead>

<tr>

<th>Customer</th>
<th>Mobile</th>
<th>Address</th>
<th>Items</th>
<th>Total</th>
<th>Status</th>
<th>Delivery Boy</th>
<th>Action</th>

</tr>

</thead>

<tbody>

<%
for(Order order : orderList){
%>

<form action="../updateOrderStatus" method="post">

<input type="hidden"
name="orderId"
value="<%=order.getOrderId()%>">

<tr>

<td><%=order.getCustomerName()%></td>

<td><%=order.getMobile()%></td>

<td class="address">
<%=order.getAddress()%>
</td>

<td class="items">
<%=order.getItems()%>
</td>

<td>
&#8377; <%=String.format("%.2f",order.getTotalAmount())%>
</td>

<td>

<select
name="status"
class="form-select statusSelect"
disabled>

<option value="Placed"
<%=order.getOrderStatus().equals("Placed")?"selected":""%>>
Placed
</option>

<option value="Preparing"
<%=order.getOrderStatus().equals("Preparing")?"selected":""%>>
Preparing
</option>

<option value="Out For Delivery"
<%=order.getOrderStatus().equals("Out For Delivery")?"selected":""%>>
Out For Delivery
</option>

<option value="Delivered"
<%=order.getOrderStatus().equals("Delivered")?"selected":""%>>
Delivered
</option>

<option value="Cancelled"
<%=order.getOrderStatus().equals("Cancelled")?"selected":""%>>
Cancelled
</option>

</select>

</td>

<td>



<select
name="deliveryBoyId"
class="form-select deliverySelect"
disabled>

    <option value="">Select Delivery Boy</option>

    <%
    for(DeliveryBoy d : deliveryBoyList){
    %>

    <option value="<%=d.getDeliveryBoyId()%>"
        <%= (order.getDeliveryBoyId() == d.getDeliveryBoyId()) ? "selected" : "" %>>
        <%=d.getFullName()%>
    </option>

    <%
    }
    %>

</select>

</td>

<td>

<button
type="button"
class="btn btn-warning editBtn">

<i class="bi bi-pencil-square"></i>

Update

</button>

<button
type="submit"
class="btn btn-success saveBtn d-none">

<i class="bi bi-check-circle-fill"></i>

Save

</button>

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

let row = btn.closest("tr");

row.querySelector(".statusSelect").disabled = false;

row.querySelector(".deliverySelect").disabled = false;

row.querySelector(".saveBtn").classList.remove("d-none");

btn.classList.add("d-none");

});

});

</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>