<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Food Delivery - Login</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Bootstrap Icons -->
<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

body{
 /*    background:linear-gradient(135deg,#ff512f,#dd2476); */
    height:100vh;
   /*  display:flex;
    justify-content:center;
    align-items:center; */
    font-family:Arial, Helvetica, sans-serif;
}

.card1{

 display:flex;
    justify-content:center;
    align-items:center;
       margin-top: 40px;
}

/* Navbar */

.navbar{
    box-shadow:0 2px 10px rgba(0,0,0,.2);
}


.login-card{
    width:420px;
    border:none;
    border-radius:20px;
    box-shadow:0 15px 35px rgba(0,0,0,.3);
}

.card-header{
    background:#ff5722;
    color:white;
    text-align:center;
    padding:25px;
    border-radius:20px 20px 0 0;
}

.card-header h2{
    margin:0;
    font-weight:bold;
}

.form-control{
    height:50px;
    border-radius:10px;
}

.btn-login{
    width:100%;
    height:50px;
    font-size:18px;
    border-radius:10px;
    background:#ff5722;
    border:none;
}

.btn-login:hover{
    background:#e64a19;
}

.register-link{
    text-align:center;
    margin-top:20px;
}

.register-link a{
    text-decoration:none;
    font-weight:bold;
}

.food-icon{
    font-size:60px;
}

</style>

</head>
<body>

<!-- Navbar -->

<nav class="navbar navbar-expand-lg navbar-dark bg-danger shadow">

<div class="container">

<a class="navbar-brand fw-bold" href="home.jsp">
<img src="./images/logo1.png"
     alt="Logo" width="250px" height="50px">
</a>

<button class="navbar-toggler"
type="button"
data-bs-toggle="collapse"
data-bs-target="#navbarNav">

<span class="navbar-toggler-icon"></span>

</button>

<div class="collapse navbar-collapse" id="navbarNav">

<ul class="navbar-nav ms-auto">

    <li class="nav-item">
        <a class="nav-link active" href="home.jsp">
            <i class="bi bi-house-door-fill"></i>
            Home
        </a>
    </li>

    <li class="nav-item">
        <a class="nav-link" href="Food.jsp">
            <i class="bi bi-grid-fill"></i>
            Menu
        </a>
    </li>

    <li class="nav-item">
        <a class="nav-link" href="cart.jsp">
            <i class="bi bi-cart-fill"></i>
            Cart
        </a>
    </li>
     
 

</ul>



</div>

</div>

</nav>

<div class="card1">

<div class="card login-card">
    <div class="card-header">

        <div class="food-icon">
            🍔
        </div>

        <h2>Food Delivery</h2>

        <p class="mb-0">
            Login to your account
        </p>

    </div>

    <div class="card-body p-4">

        <form action="login" method="post">

            <!-- Email -->

            <div class="mb-3">

                <label class="form-label">
                    <i class="bi bi-envelope-fill"></i>
                    Email
                </label>

                <input
                    type="email"
                    name="email"
                    class="form-control"
                    placeholder="Enter Email"
                    required>

            </div>

            <!-- Password -->

            <div class="mb-3">

                <label class="form-label">
                    <i class="bi bi-lock-fill"></i>
                    Password
                </label>

                <input
                    type="password"
                    name="password"
                    class="form-control"
                    placeholder="Enter Password"
                    required>

            </div>

            <button
                type="submit"
                class="btn btn-login text-white">

                <i class="bi bi-box-arrow-in-right"></i>
                Login

            </button>

        </form>

        <div class="register-link">

            Don't have an account?

            <a href="register.jsp">
                Register Here
            </a>

        </div>

    </div>

</div>
</div>
<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>