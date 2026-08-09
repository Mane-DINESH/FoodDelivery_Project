<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<!-- Bootstrap Icons -->
<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

body{
 /*   background:linear-gradient(135deg,#ff512f,#dd2476); */
    font-family:Arial, Helvetica, sans-serif;
}

.card{
    border:none;
    border-radius:15px;
    box-shadow:0 8px 25px rgba(0,0,0,.15);
}

.card-header{
      background:#ff5722;
    color:white;
 
    text-align:center;
    padding:25px;
    border-radius:15px 15px 0 0;
}

.card-header h2{
    margin:0;
    font-weight:bold;
}

.card-header p{
    margin-top:5px;
    font-size:15px;
}

.form-control{
    height:50px;
    border-radius:10px;
}

.form-control:focus{
    border-color:#dc3545;
    box-shadow:0 0 0 .2rem rgba(220,53,69,.25);
}

textarea.form-control{
    height:100px;
    resize:none;
}

.btn-register{
    width:100%;
    height:50px;
    background:#ff5722;
    border:none;
    font-size:18px;
    font-weight:bold;
    border-radius:10px;
}

.btn-register:hover{
    background:#e64a19;
}

.login-link{
    text-align:center;
    margin-top:20px;
}

.login-link a{
    color:blue;
    text-decoration:none;
    font-weight:bold;
}

.login-link a:hover{
    text-decoration:underline;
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

<div class="container mt-5">

    <div class="row justify-content-center">

        <div class="col-md-7 col-lg-6">

            <div class="card">

                <div class="card-header">

                    <h2>Create Account</h2>

                    <p>Register to continue</p>

                </div>

                <div class="card-body p-4">

                    <form action="register" method="post">

                        <div class="mb-3">

                            <label class="form-label">
                                Full Name
                            </label>

                            <input
                                type="text"
                                class="form-control"
                                name="name"
                                placeholder="Enter Full Name"
                                required>

                        </div>

                        <div class="mb-3">

                            <label class="form-label">
                                Email Address
                            </label>

                            <input
                                type="email"
                                class="form-control"
                                name="email"
                                placeholder="Enter Email Address"
                                required>

                        </div>

                        <div class="mb-3">

                            <label class="form-label">
                                Password
                            </label>

                            <input
                                type="password"
                                class="form-control"
                                name="password"
                                placeholder="Enter Password"
                                required>

                        </div>

                        <div class="mb-3">

                            <label class="form-label">
                                Mobile Number
                            </label>

                            <input
                                type="text"
                                class="form-control"
                                name="mobile"
                                maxlength="10"
                                placeholder="Enter Mobile Number"
                                required>

                        </div>

                        <div class="mb-4">

                            <label class="form-label">
                                Address
                            </label>

                            <textarea
                                class="form-control"
                                name="address"
                                placeholder="Enter Your Address"
                                required></textarea>

                        </div>

                        <button
                            type="submit"
                            class="btn btn-primary btn-register">

                            Register

                        </button>

                    </form>

                    <div class="login-link">

                        Already have an account?

                        <a href="login.jsp">
                            Login Here
                        </a>

                    </div>

                </div>

            </div>

        </div>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>