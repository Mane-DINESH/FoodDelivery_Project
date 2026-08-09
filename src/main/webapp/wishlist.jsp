 
 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%@ page import="java.util.*,dao.WishlistDAO,model.Wishlist" %>


<%
String userName = (String) session.getAttribute("userName");

if(userName == null){
    response.sendRedirect("home.jsp");
    return;
}

/* ---------------- Pagination setup ---------------- */
final int PAGE_SIZE = 5;
int currentPage = 1;

try {
    String pageParam = request.getParameter("page");
    if (pageParam != null && !pageParam.trim().isEmpty()) {
        currentPage = Integer.parseInt(pageParam.trim());
    }
} catch (NumberFormatException e) {
    currentPage = 1;
}
if (currentPage < 1) currentPage = 1;
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Wishlist | FoodExpress</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Bootstrap Icons -->
<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<!-- Google Font -->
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
    --surface:#ffffff;
    --bg:#f6f7fb;
    --radius:16px;
    --shadow-sm:0 2px 10px rgba(17,17,26,.06);
    --shadow-md:0 10px 30px rgba(17,17,26,.08);
    --shadow-lg:0 20px 45px rgba(220,53,69,.15);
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

/* ---------------- Page Header ---------------- */

.wishlist-hero{
    background:linear-gradient(135deg,var(--primary-dark),var(--primary));
    padding:34px 0 60px;
    color:#fff;
    text-align:center;
    position:relative;
    overflow:hidden;
    margin-bottom:0;
    margin-top:5px;
}

.wishlist-hero::after{
    content:"";
    position:absolute;
    inset:0;
    background:radial-gradient(circle at 20% 20%,rgba(255,255,255,.12),transparent 40%),
               radial-gradient(circle at 80% 80%,rgba(255,255,255,.1),transparent 45%);
}

.wishlist-hero h2{
    position:relative;
    font-weight:800;
    font-size:2.3rem;
    margin-bottom:8px;
    letter-spacing:.3px;
}

.wishlist-hero p{
    position:relative;
    color:rgba(255,255,255,.9);
    font-size:15px;
    margin:0;
}

/* ---------------- Content Wrapper ---------------- */

.wishlist-wrap{
       margin-top: 35px;
    padding-bottom:60px;
}

.wishlist-card{
    background:var(--surface);
    border-radius:var(--radius);
    box-shadow:var(--shadow-md);
    overflow:hidden;
}

/* ---------------- Result summary bar ---------------- */

.result-bar{
    display:flex;
    align-items:center;
    justify-content:space-between;
    flex-wrap:wrap;
    gap:10px;
    padding:18px 22px;
    border-bottom:1px solid #f1f1f4;
    background:#fff;
}

.result-bar .count-text{
    font-size:14px;
    color:var(--muted);
    font-weight:500;
}

.result-bar .count-text b{
    color:var(--primary-dark);
}

.result-bar .badge-total{
    background:#fdecea;
    color:var(--primary-dark);
    font-weight:700;
    font-size:13px;
    padding:7px 14px;
    border-radius:50px;
}

/* ---------------- Table (Desktop) ---------------- */

.table{
    background:#fff;
    margin-bottom:0;
}

.table thead th{
    background:#fff5f5;
    color:var(--primary-dark);
    white-space:nowrap;
    font-weight:700;
    font-size:13.5px;
    text-transform:uppercase;
    letter-spacing:.5px;
    border-bottom:2px solid #f4c7cb;
    padding:16px 14px;
}

.table td{
    vertical-align:middle;
    padding:14px;
    font-size:14.5px;
    border-color:#f1f1f4;
}

.table tbody tr{
    transition:.2s;
}

.table tbody tr:hover{
    background:#fffaf9;
}

.food-img{
    width:90px;
    height:70px;
    object-fit:cover;
    border-radius:12px;
    box-shadow:0 4px 10px rgba(0,0,0,.1);
}

.food-name{
    font-weight:600;
    color:var(--ink);
}

.price-tag{
    font-weight:700;
    color:var(--primary-dark);
    font-size:15px;
}

.btn{
    margin:2px;
    border-radius:10px;
    font-weight:500;
    font-size:13.5px;
    padding:8px 14px;
    transition:.2s;
}

.btn-primary{
    background:var(--primary);
    border-color:var(--primary);
}

.btn-primary:hover{
    background:var(--primary-dark);
    border-color:var(--primary-dark);
    transform:translateY(-2px);
}

.btn-danger{
    background:#fff;
    border:1.5px solid var(--primary);
    color:var(--primary);
}

.btn-danger:hover{
    background:var(--primary);
    color:#fff;
    transform:translateY(-2px);
}

.btn-secondary{
    background:var(--ink);
    border-color:var(--ink);
    border-radius:50px;
    padding:10px 28px;
    font-weight:500;
}

.btn-secondary:hover{
    background:#000;
    transform:translateY(-2px);
}

/* ---------------- Empty State ---------------- */

.empty-state{
    padding:60px 20px;
    text-align:center;
}

.empty-state i{
    font-size:56px;
    color:#f4b8bd;
    margin-bottom:16px;
    display:inline-block;
}

.empty-state h5{
    font-weight:700;
    color:var(--ink);
    margin-bottom:6px;
}

.empty-state p{
    color:var(--muted);
    font-size:14.5px;
    margin-bottom:20px;
}

/* ---------------- Pagination ---------------- */

.pagination-wrap{
    display:flex;
    justify-content:center;
    padding:24px 22px 6px;
    background:#fff;
}

.pagination{
    margin:0;
}

.pagination .page-link{
    color:var(--primary);
    border-radius:10px;
    margin:0 4px;
    border:1.5px solid #f4c7cb;
    font-weight:600;
    min-width:42px;
    text-align:center;
    transition:.25s;
}

.pagination .page-link:hover{
    background:var(--primary);
    border-color:var(--primary);
    color:#fff;
}

.pagination .page-item.active .page-link{
    background:var(--primary);
    border-color:var(--primary);
    color:#fff;
    box-shadow:0 4px 12px rgba(220,53,69,.3);
}

.pagination .page-item.disabled .page-link{
    color:#c9ccd1;
    border-color:#eee;
    background:#fafafa;
    pointer-events:none;
}

/* ---------------- Footer ---------------- */

.footer{
    background:linear-gradient(135deg,#b71c1c,#d32f2f,#e53935);
    color:#fff;
    padding:60px 0 20px;
    margin-top:70px;
}
.footer-logo img{
    border-radius:6px;
    background:#fff;
    padding:6px 10px;
}
.footer-text{
    color:#f8f9fa;
    line-height:26px;
    font-size:14.5px;
    margin-top:16px;
}
.footer h5{
    color:#fff;
    margin-bottom:20px;
    font-weight:bold;
    border-bottom:2px solid var(--gold);
    display:inline-block;
    padding-bottom:5px;
    font-size:16px;
}
.footer-links{ list-style:none; padding:0; }
.footer-links li{ margin-bottom:12px; }
.footer-links a{
    color:#ffffff;
    text-decoration:none;
    transition:.3s;
    font-size:14.5px;
}
.footer-links a:hover{ color:var(--gold); padding-left:6px; }
.footer p{ color:#f8f9fa; margin-bottom:12px; font-size:14.5px; }
.footer p i{ color:var(--gold); margin-right:10px; }
.social-icons{ margin-top:20px; }
.social-icons a{
    width:42px;
    height:42px;
    display:inline-flex;
    justify-content:center;
    align-items:center;
    border-radius:50%;
    background:rgba(255,255,255,.15);
    color:white;
    margin-right:10px;
    font-size:18px;
    transition:.3s;
}
.social-icons a:hover{
    background:var(--gold);
    color:var(--primary-dark);
    transform:translateY(-6px);
}
.footer hr{ border:1px solid rgba(255,255,255,.25); }
.copyright{ text-align:center; color:#fff; font-size:14px; margin-top:20px; }

/* ================= RESPONSIVE ================= */

@media(max-width:991px){

    .wishlist-hero h2{
        font-size:1.9rem;
    }
}

@media(max-width:768px){

    .footer{ text-align:center; }

    .wishlist-hero{
        padding:44px 0 80px;
    }

    .wishlist-hero h2{
        font-size:1.6rem;
    }

    .wishlist-wrap{
        margin-top:-50px;
    }

    .result-bar{
        flex-direction:column;
        align-items:flex-start;
    }

    /* Convert table to stacked cards */

    .table thead{
        display:none;
    }

    .table, .table tbody, .table tr, .table td{
        display:block;
        width:100%;
    }

    .table tbody tr{
        background:#fff;
        border-radius:14px;
        box-shadow:var(--shadow-sm);
        margin-bottom:16px;
        padding:16px;
        border:1px solid #f1f1f4;
    }

    .table tbody tr:hover{
        background:#fff;
    }

    .table td{
        border:none;
        padding:6px 0;
        text-align:left !important;
        display:flex;
        align-items:center;
        justify-content:space-between;
        gap:12px;
    }

    .table td::before{
        content:attr(data-label);
        font-weight:700;
        color:var(--primary-dark);
        font-size:12px;
        text-transform:uppercase;
        letter-spacing:.4px;
        flex-shrink:0;
    }

    .table td.img-cell{
        justify-content:flex-start;
    }

    .table td.img-cell::before{
        display:none;
    }

    .table td.action-cell{
        flex-direction:column;
        align-items:stretch;
        margin-top:8px;
    }

    .table td.action-cell::before{
        display:none;
    }

    .table td.action-cell .btn{
        width:100%;
        margin:4px 0;
    }

    .empty-cell{
        display:block !important;
    }

    .empty-cell::before{
        display:none;
    }

    .pagination .page-link{
        min-width:38px;
        padding:6px 10px;
        font-size:13px;
    }
}

@media(max-width:480px){

    .wishlist-hero h2{
        font-size:1.4rem;
    }

    .food-img{
        width:70px;
        height:55px;
    }
}

</style>

</head>

<body>

<!-- Navbar -->

<nav class="navbar navbar-expand-lg navbar-dark">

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
        <a class="nav-link" href="home.jsp">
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

<!-- Hero Header -->

<div class="wishlist-hero">
    <div class="container">
        <h2><i class="bi bi-heart-fill"></i>&nbsp; My Wishlist</h2>
        <p>All your favorite dishes, saved in one place.</p>
    </div>
</div>

<!-- Wishlist -->

<div class="container wishlist-wrap">

    <div class="wishlist-card">

<%
Integer userId = (Integer) session.getAttribute("userId");

int totalItems = 0;
int totalPages = 1;
int startIndex = 0;
int endIndex = 0;
List<Wishlist> pagedList = new ArrayList<Wishlist>();

if (userId != null) {

    WishlistDAO dao = new WishlistDAO();
    List<Wishlist> list = dao.getWishlistByUser(userId);

    totalItems = list.size();
    totalPages = (int) Math.ceil((double) totalItems / PAGE_SIZE);
    if (totalPages < 1) totalPages = 1;
    if (currentPage > totalPages) currentPage = totalPages;

    startIndex = (currentPage - 1) * PAGE_SIZE;
    endIndex = Math.min(startIndex + PAGE_SIZE, totalItems);

    if (totalItems > 0) {
        pagedList = list.subList(startIndex, endIndex);
    }
%>

        <% if (totalItems > 0) { %>
        <div class="result-bar">
            <div class="count-text">
                Showing <b><%= startIndex + 1 %>&ndash;<%= endIndex %></b> of <b><%= totalItems %></b> saved items
            </div>
            <div class="badge-total">
                <i class="bi bi-heart-fill"></i>&nbsp; <%= totalItems %> item<%= totalItems == 1 ? "" : "s" %>
            </div>
        </div>
        <% } %>

        <div class="table-responsive">

        <table class="table table-hover align-middle mb-0">

            <thead>

                <tr>
                    <th>Sr No</th>
                    <th>Image</th>
                    <th>Food Name</th>
                    <th>Price</th>
                    <th width="200">Action</th>
                </tr>

            </thead>

        <tbody>

<%
    int srNo = startIndex + 1;

    for (Wishlist w : pagedList) {
%>

<tr>

    <td data-label="Sr No"><%= srNo++ %></td>

    <td class="img-cell" data-label="Image">
       <img src="images/<%= w.getImage() %>" class="food-img">
    </td>

    <td data-label="Food Name"><span class="food-name"><%= w.getFoodName() %></span></td>

    <td data-label="Price"><span class="price-tag">₹<%= w.getPrice() %></span></td>

    <td class="action-cell" data-label="Action">

       <a href="productDetails.jsp?id=<%=w.getFoodId()%>"
           class="btn btn-primary btn-sm">
            <i class="bi bi-eye-fill"></i> View
        </a>

       <a href="DeleteWishlistServlet?id=<%= w.getWishlistId() %>&page=<%= currentPage %>"
   class="btn btn-danger btn-sm"
   onclick="return confirm('Remove this item from wishlist?')">

    <i class="bi bi-trash-fill"></i> Remove

</a>
    </td>

</tr>

<%
    }

    if (totalItems == 0) {
%>

<tr>
    <td colspan="5" class="empty-cell">
        <div class="empty-state">
            <i class="bi bi-heart"></i>
            <h5>Your wishlist is empty</h5>
            <p>Browse the menu and tap the heart icon to save your favorite dishes here.</p>
            <a href="Food.jsp" class="btn btn-primary">
                <i class="bi bi-grid-fill"></i> Browse Menu
            </a>
        </div>
    </td>
</tr>

<%
    }

} else {
%>

<tr>
    <td colspan="5" class="empty-cell">
        <div class="empty-state">
            <i class="bi bi-person-x"></i>
            <h5>Please login first</h5>
            <p>You need to be logged in to view your wishlist.</p>
            <a href="index.jsp" class="btn btn-primary">
                <i class="bi bi-box-arrow-in-right"></i> Login
            </a>
        </div>
    </td>
</tr>

<%
}
%>

</tbody>

        </table>

        </div>

        <!-- Pagination: only rendered when items exceed one page (5 per page) -->
        <% if (totalItems > PAGE_SIZE) { %>
        <div class="pagination-wrap">
            <nav aria-label="Wishlist pagination">
                <ul class="pagination">

                    <li class="page-item <%= currentPage == 1 ? "disabled" : "" %>">
                        <a class="page-link" href="wishlist.jsp?page=<%= currentPage - 1 %>" aria-label="Previous">
                            <i class="bi bi-chevron-left"></i>
                        </a>
                    </li>

                    <% for (int i = 1; i <= totalPages; i++) { %>
                    <li class="page-item <%= i == currentPage ? "active" : "" %>">
                        <a class="page-link" href="wishlist.jsp?page=<%= i %>"><%= i %></a>
                    </li>
                    <% } %>

                    <li class="page-item <%= currentPage == totalPages ? "disabled" : "" %>">
                        <a class="page-link" href="wishlist.jsp?page=<%= currentPage + 1 %>" aria-label="Next">
                            <i class="bi bi-chevron-right"></i>
                        </a>
                    </li>

                </ul>
            </nav>
        </div>
        <% } %>

    </div>

    <div class="text-center mt-4">

        <a href="home.jsp" class="btn btn-secondary">

            <i class="bi bi-arrow-left-circle"></i>

            Continue Shopping

        </a>

    </div>

</div>

<!-- Footer -->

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
 