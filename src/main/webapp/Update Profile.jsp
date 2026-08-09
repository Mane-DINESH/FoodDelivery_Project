<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="model.User"%>
<%@ page import="dao.UserDAO"%>

<%
Integer userId = (Integer) session.getAttribute("userId");

if(userId == null){
    response.sendRedirect("login.jsp");
    return;
}

UserDAO dao = new UserDAO();
User user = dao.getUserById(userId);

if(user == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<%
String userName = (String) session.getAttribute("userName");

if(userName == null){
    response.sendRedirect("home.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Profile | FoodExpress</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap" rel="stylesheet">

<style>

:root{
    --primary:#dc3545;
    --primary-dark:#b71c1c;
    --primary-light:#e53935;
    --gold:#ffc107;
    --ink:#212529;
    --muted:#6c757d;
    --bg:#f6f7fb;
    --radius:20px;
    --shadow-sm:0 2px 10px rgba(17,17,26,.06);
    --shadow-md:0 10px 30px rgba(17,17,26,.08);
    --shadow-lg:0 20px 45px rgba(220,53,69,.18);
}

*{
    font-family:'Poppins',sans-serif;
}

body{
    background:var(--bg);
    color:var(--ink);
}

a{
    text-decoration:none;
}

/* ---------------- Navbar ---------------- */

.navbar{
    background:linear-gradient(135deg,var(--primary-dark),var(--primary),var(--primary-light)) !important;
    box-shadow:0 4px 20px rgba(183,28,28,.25);
    padding:14px 0;
}

.navbar-brand img{
    filter:drop-shadow(0 2px 4px rgba(0,0,0,.15));
}

.navbar .nav-link{
    font-weight:500;
    padding:8px 16px !important;
    border-radius:50px;
    transition:.25s;
}

.navbar .nav-link:hover,
.navbar .nav-link.active{
    background:rgba(255,255,255,.18);
    color:#fff !important;
}

.navbar .dropdown-toggle{
    background:rgba(255,255,255,.12);
    border-radius:50px;
    padding:8px 16px !important;
}

.dropdown-menu{
    border:none;
    border-radius:14px;
    box-shadow:var(--shadow-md);
    padding:8px;
    margin-top:12px !important;
}

.dropdown-item{
    border-radius:10px;
    padding:9px 14px;
    font-weight:500;
    transition:.2s;
}

.dropdown-item:hover{
    background:#fdecea;
    color:var(--primary);
}

/* ---------------- Profile Hero ---------------- */

.profile-hero{
    background:linear-gradient(135deg,var(--primary-dark),var(--primary));
    padding:56px 0 110px;
    color:#fff;
    text-align:center;
    position:relative;
    overflow:hidden;
}

.profile-hero::after{
    content:"";
    position:absolute;
    inset:0;
    background:radial-gradient(circle at 20% 20%,rgba(255,255,255,.12),transparent 40%),
               radial-gradient(circle at 80% 80%,rgba(255,255,255,.1),transparent 45%);
}

.profile-hero h2{
    position:relative;
    font-weight:800;
    font-size:2.2rem;
    margin-bottom:8px;
}

.profile-hero p{
    position:relative;
    color:rgba(255,255,255,.9);
    font-size:15px;
    margin:0;
}

/* ---------------- Profile Card ---------------- */

.profile-wrap{
    margin-top:55px;
    padding-bottom:60px;
}

.card{

    border:none;
    border-radius:var(--radius);
    box-shadow:var(--shadow-lg);
    overflow:hidden;

}

.card-header{

    background:transparent;
    color:var(--ink);
    text-align:center;
    padding:42px 24px 24px;
    border:none;
    position:relative;
        margin-top: 70px;

}

.avatar-ring{
    width:96px;
    height:96px;
    border-radius:50%;
    background:linear-gradient(135deg,#fff5f5,#fff);
    border:4px solid #fff;
    box-shadow:0 8px 24px rgba(220,53,69,.25);
    display:flex;
    align-items:center;
    justify-content:center;
    margin:-88px auto 18px;
    position:relative;
    z-index:2;
}

.profile-icon{

    font-size:52px;
    color:var(--primary);

}

.card-header h3{
    font-weight:800;
    font-size:1.5rem;
    margin-bottom:4px;
}

.card-header p{
    color:var(--muted);
    font-size:14.5px;
}

.card-body{
    padding:8px 40px 40px;
}

/* ---------------- Form ---------------- */

.form-label{
    font-weight:600;
    font-size:13.5px;
    text-transform:uppercase;
    letter-spacing:.4px;
    color:var(--muted);
    margin-bottom:8px;
}

.input-icon-wrap{
    position:relative;
}

.input-icon-wrap i{
    position:absolute;
    left:16px;
    top:50%;
    transform:translateY(-50%);
    color:#c9ccd1;
    font-size:15px;
    z-index:2;
}

.input-icon-wrap textarea ~ i{
    top:22px;
    transform:none;
}

.form-control{

    border-radius:12px;
    border:1.5px solid #eee;
    padding:12px 16px 12px 42px;
    font-size:14.5px;
    background:#fafafc;
    transition:.2s;

}

.form-control:focus{
    border-color:var(--primary);
    box-shadow:0 0 0 4px rgba(220,53,69,.1);
    background:#fff;
}

textarea{

    resize:none;

}

textarea.form-control{
    padding-top:14px;
}

.form-hint{
    font-size:12.5px;
    color:#adb5bd;
    margin-top:6px;
}

/* ---------------- Buttons ---------------- */

.btn{
    border-radius:12px;
    font-weight:600;
    font-size:15px;
    padding:13px 20px;
    transition:.25s;
}

.btn-update{

    background:var(--primary);
    color:white;
    border:none;
    box-shadow:0 10px 22px rgba(220,53,69,.28);

}

.btn-update:hover{

    background:var(--primary-dark);
    color:white;
    transform:translateY(-2px);

}

.btn-secondary{
    background:#f1f2f5;
    color:var(--ink);
    border:none;
}

.btn-secondary:hover{
    background:#e6e7eb;
    color:var(--ink);
    transform:translateY(-2px);
}

hr.form-divider{
    border:none;
    border-top:1px solid #f1f1f4;
    margin:26px 0;
}

.section-tag{
    font-size:12px;
    font-weight:700;
    text-transform:uppercase;
    letter-spacing:.6px;
    color:var(--primary);
    margin-bottom:14px;
}

/* Footer */
.footer{

    background:linear-gradient(135deg,#b71c1c,#d32f2f,#e53935);
    color:#fff;
    padding:60px 0 20px;
    margin-top:70px;
    animation:fadeUp .8s ease;

}

.footer-logo{

    font-size:32px;
    font-weight:bold;
    color:#fff;
    margin-bottom:15px;
    text-shadow:2px 2px 8px rgba(0,0,0,.3);

}

.footer-text{

    color:#f8f9fa;
    line-height:28px;

}

.footer h5{

    color:#fff;
    margin-bottom:20px;
    font-weight:bold;
    border-bottom:2px solid #ffc107;
    display:inline-block;
    padding-bottom:5px;

}

.footer-links{

    list-style:none;
    padding:0;

}

.footer-links li{

    margin-bottom:12px;

}

.footer-links a{

    color:#ffffff;
    text-decoration:none;
    transition:.3s;

}

.footer-links a:hover{

    color:#ffc107;
    padding-left:10px;

}

.footer p{

    color:#f8f9fa;
    margin-bottom:12px;

}

.footer p i{

    color:#ffc107;
    margin-right:10px;

}

/* Social Icons */

.social-icons{

    margin-top:20px;

}

.social-icons a{

    width:45px;
    height:45px;
    display:inline-flex;
    justify-content:center;
    align-items:center;
    border-radius:50%;
    background:rgba(255,255,255,.2);
    color:white;
    margin-right:10px;
    font-size:20px;
    transition:.4s;

}

.social-icons a:hover{

    background:#ffc107;
    color:#dc3545;
    transform:translateY(-8px) rotate(360deg);

}

.footer hr{

    border:1px solid rgba(255,255,255,.3);

}

.copyright{

    text-align:center;
    color:#fff;
    font-size:15px;
    margin-top:20px;

}

/* Animation */

@keyframes fadeUp{

    from{

        opacity:0;
        transform:translateY(60px);

    }

    to{

        opacity:1;
        transform:translateY(0);

    }

}

/* ================= RESPONSIVE ================= */

@media(max-width:768px){

    .footer{

        text-align:center;

    }

    .social-icons{

        margin-bottom:20px;

    }

    .profile-hero{
        padding:44px 0 110px;
    }

    .profile-hero h2{
        font-size:1.7rem;
    }

    .profile-wrap{
         margin-top:55px;
    }

    .card-body{
        padding:8px 22px 30px;
    }

    .card-header{
        padding:38px 18px 20px;
    }

}

@media(max-width:480px){

    .profile-hero h2{
        font-size:1.4rem;
    }

    .avatar-ring{
        width:80px;
        height:80px;
        margin-top:-80px;
    }

    .profile-icon{
        font-size:42px;
    }

    .card-header h3{
        font-size:1.25rem;
    }

}

</style>

</head>

<body>

<!-- Navbar -->

<nav class="navbar navbar-expand-lg navbar-dark shadow">

<div class="container">

<a class="navbar-brand fw-bold" href="home.jsp">
<img src="./images/logo1.png"
     alt="Logo" width="180" height="40">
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

<ul class="navbar-nav">

<li class="nav-item dropdown">

<a class="nav-link dropdown-toggle fw-bold text-white"
href="#"
role="button"
data-bs-toggle="dropdown">

<i class="bi bi-person-circle"></i>

<%=userName%>

</a>

<ul class="dropdown-menu dropdown-menu-end">

<li>
<h6 class="dropdown-header">
Welcome, <%=userName%>
</h6>
</li>

<li>
<a class="dropdown-item" href="Update Profile.jsp">
<i class="bi bi-person"></i>
My Profile
</a>
</li>

<li>
<a class="dropdown-item" href="wishlist.jsp">
<i class="bi bi-heart"></i>
Wishlist
</a>
</li>

<li><hr class="dropdown-divider"></li>

<li>
<a class="dropdown-item text-danger" href="./index.jsp">
<i class="bi bi-box-arrow-right"></i>
Logout
</a>
</li>

</ul>

</li>

</ul>

</div>

</div>

</nav>


<div class="container profile-wrap">

<div class="row justify-content-center">

<div class="col-lg-7 col-md-9">

<div class="card">

<div class="card-header">

<div class="avatar-ring">

<i class="bi bi-person-fill profile-icon"></i>

</div>

<h3>Update Profile</h3>

<p class="mb-0">

Manage your account information

</p>

</div>

<div class="card-body">

<form action="update" method="post">

<!-- Hidden ID -->

<input
type="hidden"
name="user_id"
value="<%=user.getId()%>">

<div class="section-tag">Personal Details</div>
<div class="row">
<!-- Name -->

<div class=" col-md-6 mb-3">

<label class="form-label">

Full Name

</label>

<div class="input-icon-wrap">

<i class="bi bi-person"></i>

<input
type="text"
class="form-control"
name="name"
value="<%=user.getName()%>"
required>

</div>

</div>

<!-- Email -->

<div class=" col-md-6 mb-3">

<label class="form-label">

Email

</label>

<div class="input-icon-wrap">

<i class="bi bi-envelope"></i>

<input
type="email"
class="form-control"
name="email"
value="<%=user.getEmail()%>"
required>

</div>

</div>

</div>

<!-- Mobile -->

<div class="mb-3">

<label class="form-label">

Mobile Number

</label>

<div class="input-icon-wrap">

<i class="bi bi-telephone"></i>

<input
type="text"
class="form-control"
name="mobile"
maxlength="10"
value="<%=user.getMobile()%>"
required>

</div>

</div>

<!-- Address -->

<div class="mb-3">

<label class="form-label">

Address

</label>

<div class="input-icon-wrap">

<i class="bi bi-geo-alt"></i>

<textarea
class="form-control"
rows="4"
name="address"
required><%=user.getAddress()%></textarea>

</div>

</div>

<hr class="form-divider">

<div class="section-tag">Security</div>

<!-- Password -->

<div class="mb-4">

<label class="form-label">

New Password

</label>

<div class="input-icon-wrap">

<i class="bi bi-lock"></i>

<input
type="password"
class="form-control"
name="password"
placeholder="Leave blank if you don't want to change password">

</div>

<div class="form-hint">Minimum 6 characters recommended.</div>

</div>

<div class="d-grid gap-2">

<button
type="submit"
class="btn btn-update">

<i class="bi bi-pencil-square"></i>

Update Profile

</button>

<a
href="home.jsp"
class="btn btn-secondary">

<i class="bi bi-arrow-left"></i>

Back to Home

</a>

</div>

</form>

</div>

</div>

</div>

</div>

</div>

<!-- Footer -->


<footer class="footer">

<div class="container">

<div class="row">

<!-- Company -->

<div class="col-lg-4 col-md-6 mb-4">

<h3 class="footer-logo">
<img src="./images/logo1.png"
     alt="Logo" width="180" height="40">
</h3>

<p class="footer-text">

Delivering fresh, delicious meals to your doorstep.
Fast delivery, secure payment and quality food at the best prices.

</p>

<div class="social-icons">

<a href="#"><i class="bi bi-facebook"></i></a>

<a href="#"><i class="bi bi-instagram"></i></a>

<a href="#"><i class="bi bi-twitter-x"></i></a>

<a href="#"><i class="bi bi-youtube"></i></a>

</div>

</div>

<!-- Quick Links -->

<div class="col-lg-2 col-md-6 mb-4">

<h5>Quick Links</h5>

<ul class="footer-links">

<li><a href="home.jsp">Home</a></li>

<li><a href="menu.jsp">Menu</a></li>

<li><a href="cart.jsp">Cart</a></li>

<li><a href="./wishlist.jsp">Wishlist</a></li>

</ul>

</div>

<!-- Customer -->

<div class="col-lg-3 col-md-6 mb-4">

<h5>Customer Service</h5>

<ul class="footer-links">

<li><a href="./myOrders.jsp">My Orders</a></li>

</ul>

</div>

<!-- Contact -->

<div class="col-lg-3 col-md-6">

<h5>Contact Us</h5>

<p>

<i class="bi bi-geo-alt-fill"></i>

Ahilyanagar, Maharashtra

</p>

<p>

<i class="bi bi-telephone-fill"></i>

+91 98765432XX

</p>

<p>

<i class="bi bi-envelope-fill"></i>

goodfood@gmail.com

</p>

<p>

<i class="bi bi-clock-fill"></i>

10:00 AM - 11:00 PM

</p>

</div>

</div>

<hr>

<div class="text-center copyright">

© 2026 <b>FoodExpress</b> | All Rights Reserved

</div>

</div>

</footer>



<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
