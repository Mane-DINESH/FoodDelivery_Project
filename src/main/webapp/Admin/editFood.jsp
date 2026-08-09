<%@page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@page import="dao.FoodDAO"%>
<%@page import="dao.CategoryDAO"%>
<%@page import="model.Food"%>
<%@page import="model.Category"%>
<%@page import="java.util.List"%>

<%
int id = Integer.parseInt(request.getParameter("id"));

FoodDAO foodDAO = new FoodDAO();
Food food = foodDAO.getFoodById(id);

CategoryDAO categoryDAO = new CategoryDAO();
List<Category> categoryList = categoryDAO.getAllCategories();
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Update Food</title>

<link
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

body{

background:#f4f6f9;

}

.card{

margin-top:40px;
border:none;
border-radius:15px;
box-shadow:0 5px 15px rgba(0,0,0,.2);

}

.card-header{

background:#dc3545;
color:white;
font-size:24px;
font-weight:bold;

}

img{

width:180px;
height:150px;
object-fit:cover;
border-radius:10px;
border:2px solid #ddd;

}

.btn-danger{

width:100%;

}

</style>

</head>

<body>

<div class="container">

<div class="row justify-content-center">

<div class="col-md-8">

<div class="card">

<div class="card-header text-center">

<i class="bi bi-pencil-square"></i>

Update Food Item

</div>

<div class="card-body">

<form action="../updateFood"
method="post"
enctype="multipart/form-data">

<input
type="hidden"
name="foodId"
value="<%=food.getFoodId()%>">

<div class="mb-3">

<label class="form-label">

Category

</label>

<select
class="form-select"
name="categoryId"
required>

<%
for(Category c : categoryList){
%>

<option
value="<%=c.getCategoryId()%>"

<%= food.getCategoryId()==c.getCategoryId() ? "selected" : "" %>>

<%=c.getCategoryName()%>

</option>

<%
}
%>

</select>

</div>

<div class="mb-3">

<label class="form-label">

Food Name

</label>

<input
type="text"
class="form-control"
name="foodName"
value="<%=food.getFoodName()%>"
required>

</div>

<div class="mb-3">

<label class="form-label">

Description

</label>

<textarea
class="form-control"
rows="4"
name="description"><%=food.getDescription()%></textarea>

</div>

<div class="mb-3">

<label class="form-label">

Price

</label>

<input
type="number"
step="0.01"
class="form-control"
name="price"
value="<%=food.getPrice()%>"
required>

</div>

<div class="mb-3">

<label class="form-label">

Current Image

</label>

<br>

<img src="../images/<%=food.getImage()%>">

</div>

<div class="mb-3">

<label class="form-label">

Change Image

</label>

<input
type="file"
class="form-control"
name="image">

</div>

<div class="mb-3">

<label class="form-label">

Availability

</label>

<select
class="form-select"
name="availability">

<option
value="Available"

<%=food.getAvailability().equals("Available")?"selected":""%>>

Available

</option>

<option
value="Out Of Stock"

<%=food.getAvailability().equals("Out Of Stock")?"selected":""%>>

Out Of Stock

</option>

</select>

</div>

<button
type="submit"
class="btn btn-danger">

<i class="bi bi-check-circle-fill"></i>

Update Food

</button>

</form>

</div>

</div>

</div>

</div>

</div>

</body>

</html>