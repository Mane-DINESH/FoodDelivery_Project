<%@page import="java.util.List"%>
<%@page import="dao.CategoryDAO"%>
<%@page import="model.Category"%>

<%
CategoryDAO dao=new CategoryDAO();
List<Category> list=dao.getAllCategories();
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Manage Category</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

body{
background:#f5f5f5;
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

/* Top */

.topbar{
    background:white;
    padding:18px;
    box-shadow:0 2px 10px rgba(0,0,0,.15);
    margin-top:-40px;
    margin-bottom:20px;

}

.profile{
    font-weight:bold;
    color:#dc3545;
}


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
    color:white;
}

.sidebar i{
    margin-right:10px;
}

.main{
display:flex;
}
</style>

</head>

<body>

<div class="main">

<!-- Sidebar -->

<div class="col-lg-2 sidebar">

<img src="${pageContext.request.contextPath}/images/logo1.png"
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

<div class="container mt-5">

<div class="topbar d-flex justify-content-between">

<h3>Manage Categories</h3>

<div class="profile">

<i class="bi bi-person-circle"></i>

Administrator

</div>

</div>

<div class="card">

<div class="card-body">

<table class="table table-bordered table-hover">

<thead>

<tr>

<th>ID</th>

<th>Category Name</th>

<th>Action</th>

</tr>

</thead>

<tbody>

<%
for(Category c:list){
%>

<form action="../UpdateCategoryServlet" method="post">

<tr>

<td>
    <%=c.getCategoryId()%>
    <input type="hidden" name="categoryId" value="<%=c.getCategoryId()%>">
</td>

<td>

  

    <!-- Display Text -->
    <span class="categoryText">
        <%=c.getCategoryName()%>
    </span>

    <!-- Input Field -->
    <input
        type="text"
        name="categoryName"
        class="form-control categoryInput d-none"
        value="<%=c.getCategoryName()%>">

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

        <i class="bi bi-check-circle"></i>
        Save

    </button>

    <a href="../DeleteCategoryServlet?id=<%=c.getCategoryId()%>"
       class="btn btn-danger"
       onclick="return confirm('Delete this category?')">

        <i class="bi bi-trash"></i>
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
</div>
<script>

document.querySelectorAll(".editBtn").forEach(function(button){

    button.addEventListener("click", function(){

        let row = button.closest("tr");

        let text = row.querySelector(".categoryText");
        let input = row.querySelector(".categoryInput");
        let save = row.querySelector(".saveBtn");

        // Copy current text into input
        input.value = text.innerText.trim();

        // Hide text and show input
        text.classList.add("d-none");
        input.classList.remove("d-none");

        // Focus cursor
        input.focus();

        // Hide Update button
        button.classList.add("d-none");

        // Show Save button
        save.classList.remove("d-none");

    });

});

</script>

</body>
</html>