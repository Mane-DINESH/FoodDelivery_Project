<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delivery Boy Registration</title>


<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>
body{
    background:#f4f6f9;
}

.register-card{
    max-width:700px;
    margin:40px auto;
    background:#fff;
    padding:30px;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,.2);
}

h2{
    text-align:center;
    color:#dc3545;
    margin-bottom:25px;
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
            <a href="../index.jsp">
                <i class="bi bi-box-arrow-right"></i> Logout
            </a>

        </div>

        <!-- Content -->
        <div class="col-lg-10">
        
        <div class="topbar d-flex justify-content-between">

<h3>Delivery Boy Registration</h3>

<div class="profile">

<i class="bi bi-person-circle"></i>

Administrator

</div>

</div>

            <div class="register-card">

                <h2>
                    <i class="bi bi-scooter"></i>
                    Delivery Boy Registration
                </h2>

             <form action="../DeliveryBoyRegisterServlet" method="post">
             
             <%
if(request.getParameter("success") != null){
%>

<div class="alert alert-success">
    Delivery Boy Registered Successfully.
</div>

<%
}

if(request.getParameter("error") != null){
%>

<div class="alert alert-danger">
    Registration Failed.
</div>

<%
}
%>

    <div class="row">

        <div class="col-md-4 mb-3">
            <label class="form-label">Full Name</label>
            <input type="text" name="name" class="form-control" required>
        </div>

        <div class="col-md-4 mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="email" class="form-control" required>
        </div>

        <div class="col-md-4 mb-3">
            <label class="form-label">Mobile Number</label>
            <input type="text" name="mobile" class="form-control" maxlength="10" required>
        </div>

        <div class="col-md-4 mb-3">
            <label class="form-label">Vehicle Type</label>
            <select name="vehicleType" class="form-select" required>
                <option value="">Select Vehicle</option>
                <option>Bike</option>
                <option>Scooter</option>
                <option>Bicycle</option>
            </select>
        </div>

        <div class="col-md-4 mb-3">
            <label class="form-label">Vehicle Number</label>
            <input type="text" name="vehicleNumber" class="form-control" required>
        </div>

        <div class="col-md-4 mb-3">
            <label class="form-label">License Number</label>
            <input type="text" name="licenseNumber" class="form-control" required>
        </div>

        <div class="col-md-6 mb-3">
            <label class="form-label">Password</label>
            <input type="password" name="password" class="form-control" required>
        </div>

        <div class="col-md-6 mb-3">
            <label class="form-label">Confirm Password</label>
            <input type="password" name="confirmPassword" class="form-control" required>
        </div>

        <div class="col-12 mb-3">
            <label class="form-label">Address</label>
            <textarea name="address" class="form-control" rows="3" required></textarea>
        </div>

     <div class="col-12 text-center">

    <button type="submit" class="btn btn-danger px-5">
        <i class="bi bi-person-plus-fill"></i>
        Register Delivery Boy
    </button>

    <br><br>

    <a href="manageDeliveryBoy.jsp" class="btn btn-outline-primary px-5">
        <i class="bi bi-bicycle"></i>
        Manage Delivery Boys
    </a>

</div>

    </div>

</form>

            </div>

        </div>

    </div>
</div>

</body>
</html>