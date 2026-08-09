<%@page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@page import="dao.UserDAO"%>
<%@page import="model.User"%>
<%@page import="java.util.List"%>

<%
UserDAO dao = new UserDAO();

// Get all users
List<User> allUsers = dao.getAllUsers();

// Pagination
int recordsPerPage = 20;
int currentPage = 1;

if(request.getParameter("page") != null){
    currentPage = Integer.parseInt(request.getParameter("page"));
}

int totalRecords = allUsers.size();
int totalPages = (int)Math.ceil((double)totalRecords / recordsPerPage);

int start = (currentPage - 1) * recordsPerPage;
int end = start + recordsPerPage;

if(end > totalRecords){
    end = totalRecords;
}

List<User> users = allUsers.subList(start, end);
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Registered Customers</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

body{

    background:#f4f6f9;

}

.card{

    border:none;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,.15);

}

.card-header{

    background:#dc3545;
    color:white;
    font-size:24px;
    font-weight:bold;

}

.table th{

    background:#dc3545;
    color:white;
    text-align:center;

}

.table td{

    vertical-align:middle;

}

.customer-img{

    width:45px;
    height:45px;
    border-radius:50%;
    margin-right:10px;

}

.pagination .page-link{

    color:#dc3545;

}

.pagination .page-item.active .page-link{

    background:#dc3545;
    border-color:#dc3545;
    color:white;

}

.pagination .page-link:hover{

    background:#f8d7da;
    color:#dc3545;

}


/* Sidebar */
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
}

.sidebar a:hover{
    background:#bb2d3b;
    color:white;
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

</style>

</head>


<body>

<div class="container-fluid">

<div class="row">

<div class="col-lg-2 col-md-3 sidebar">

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


<div class="col-lg-10 col-md-9">

<div class="topbar d-flex justify-content-between">

<h3> Registered Customers</h3>

<div class="profile">

<i class="bi bi-person-circle"></i>

Administrator

</div>

</div>

<div class="container mt-5">

<!-- <div class="card-header d-flex justify-content-between align-items-center">

<div>

<i class="bi bi-people-fill"></i>

Registered Customers

</div>

<a href="Dashboard.jsp" class="btn btn-light">

<i class="bi bi-speedometer2"></i>

Dashboard

</a>

</div> -->

<div class="card-body">

<div class="table-responsive">

<table class="table table-bordered table-hover">

<thead>

<tr>

<th>ID</th>

<th>Customer</th>

<th>Email</th>

<th>Mobile</th>

<th>Address</th>

<th>Password</th>

</tr>

</thead>

<tbody>

<%
for(User u : users){
%>

<tr>

<td class="text-center">

<%=u.getId()%>

</td>

<td>

<div class="d-flex align-items-center">

<img
src="https://cdn-icons-png.flaticon.com/512/847/847969.png"
class="customer-img">

<strong>

<%=u.getName()%>

</strong>

</div>

</td>

<td>

<%=u.getEmail()%>

</td>

<td>

<%=u.getMobile()%>

</td>

<td>

<%=u.getAddress()%>

</td>

<td>

<%=u.getPassword()%>

</td>

</tr>

<%
}
%>

</tbody>

</table>

</div>

<!-- Pagination -->

<div class="row mt-4">

<div class="col-md-6">

<h6>

Total Customers :

<span class="text-danger">

<%=totalRecords%>

</span>

</h6>

</div>

<div class="col-md-6">

<nav>

<ul class="pagination justify-content-end">

<%
if(currentPage > 1){
%>

<li class="page-item">

<a class="page-link"
href="customers.jsp?page=<%=currentPage-1%>">

Previous

</a>

</li>

<%
}

for(int i=1;i<=totalPages;i++){
%>

<li class="page-item <%= (i==currentPage) ? "active" : "" %>">

<a class="page-link"
href="customers.jsp?page=<%=i%>">

<%=i%>

</a>

</li>

<%
}

if(currentPage < totalPages){
%>

<li class="page-item">

<a class="page-link"
href="customers.jsp?page=<%=currentPage+1%>">

Next

</a>

</li>

<%
}
%>

</ul>

</nav>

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