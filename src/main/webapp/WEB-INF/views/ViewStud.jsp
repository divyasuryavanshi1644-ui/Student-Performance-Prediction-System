<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Student Dashboard</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>

<style>
/* ================= RESET ================= */
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

/* ================= BODY ================= */
body{
    margin:0;
    color:#fff;
    background:transparent;
    overflow-x:hidden;
}

/* ================= VIDEO ================= */
.video-bg{
    position:fixed;
    top:0;
    left:0;
    width:100%;
    height:100%;
    object-fit:cover;
    z-index:-2;
}

/* ================= OVERLAY ================= */
body::before{
    content:"";
    position:fixed;
    inset:0;
    background:rgba(11,15,20,.82);
    z-index:-1;
}

/* ================= CARD (MATCH PREDICTION STYLE) ================= */
.main-card{
    width:95%;
    max-width:1100px;

    margin:60px auto 40px auto;

    background:rgba(15,23,42,.82);
    backdrop-filter:blur(18px);

    border:1px solid rgba(56,189,248,.35);
    border-radius:18px;

    padding:25px;

    box-shadow:
        0 0 20px rgba(56,189,248,.18),
        0 0 35px rgba(56,189,248,.10);
}

/* ================= TITLE ================= */
h3{
    text-align:center;
    margin-bottom:25px;
    font-weight:700;
    color:#38bdf8;
}

/* ================= SEARCH INPUT (DARK STYLE) ================= */
.search-box input{
    background:rgba(15,23,42,.82);
    border:1px solid rgba(56,189,248,.25);
    color:white;
}

.search-box input::placeholder{
    color:#94a3b8;
}

.search-box input:focus{
    border-color:#38bdf8;
    box-shadow:0 0 10px rgba(56,189,248,.4);
}

/* ================= BUTTONS ================= */
.btn-search{
    background:linear-gradient(90deg,#38bdf8,#0ea5e9);
    border:none;
    color:#0b0f14;
    font-weight:700;
}

.btn-search:hover{
    box-shadow:0 0 15px rgba(56,189,248,0.5);
}

.btn-reset{
    border:1px solid rgba(148,163,184,0.5);
    color:white;
    background:transparent;
}

.btn-reset:hover{
    background:#1e293b;
    color:#38bdf8;
}

/* ================= TABLE (MATCH PREDICTIONS STYLE) ================= */
.table{
    --bs-table-bg: transparent;
    --bs-table-striped-bg: transparent;
    --bs-table-hover-bg: rgba(56,189,248,.08);
    --bs-table-border-color: rgba(56,189,248,.15);

    background:transparent !important;
    color:#e2e8f0 !important;
    margin:0;
}

.table>*{
    background:transparent !important;
}

/* HEADER */
.table thead tr{
    background:#0f172a !important;
}

.table thead th{
    background:#0f172a !important;
    color:#38bdf8 !important;
    border-color:rgba(56,189,248,.20) !important;
    font-weight:700;
}

/* BODY */
.table tbody tr{
    background:rgba(15,23,42,.55) !important;
    transition:.3s;
}

.table tbody tr:hover{
    background:rgba(56,189,248,.12) !important;
}

.table td{
    background:transparent !important;
    color:#e2e8f0 !important;
    border-color:rgba(56,189,248,.12) !important;
}

/* ================= DELETE BUTTON ================= */
.btn-delete{
    background:#ef4444;
    border:none;
    color:white;
    padding:5px 10px;
    border-radius:6px;
    text-decoration:none;
    font-size:13px;
}

.btn-delete:hover{
    background:#dc2626;
    box-shadow:0 0 10px rgba(239,68,68,0.4);
}

/* ================= ICON ================= */
.fa-user-circle{
    font-size:28px;
    color:#38bdf8;
}

/* ================= VIDEO ================= */
.video-bg{
    position:fixed;
    top:0;
    left:0;
    width:100%;
    height:100%;
    object-fit:cover;
    z-index:-2;
}

/* ================= OVERLAY ================= */
body::before{
    content:"";
    position:fixed;
    inset:0;
    background:rgba(11,15,20,.82);
    z-index:-1;
}
</style>

</style>
</head>

<body>
<video autoplay muted loop class="video-bg">
    <source src="${pageContext.request.contextPath}/resources/videos/videoad.mp4">
</video>

<div class="container mt-5">
<!-- ===== Search Panel ===== -->

<form action="searchStudent" method="get" class="row g-2 justify-content-center search-box mb-4">

<div class="col-lg-6 col-md-8 col-12">

<input type="text"
class="form-control"
name="word"
placeholder="Search by Name / Email / Location"
value="${word != null ? word : ''}">

</div>

<div class="col-lg-auto col-md-auto col-6">

<button class="btn btn-search w-100">Search</button>

</div>

<div class="col-lg-auto col-md-auto col-6">

<a href="searchStudent" class="btn btn-reset w-100">Reset</a>

</div>
<div class="main-card p-4">

<h3>Student List</h3>

</form>

<!-- ===== TABLE ===== -->

<div class="table-responsive">
<table class="table table-bordered table-striped">

<thead>
<tr>
<th>Photo</th>
<th>Name</th>
<th>Email</th>
<th>Contact</th>
<th>Location</th>
<th>Delete</th>
<th>Register Date</th>
</tr>
</thead>

<tbody>

<c:forEach var="student" items="${students}">
<tr>

<td>
<i class="fa-solid fa-user-circle"></i>
</td>

<td>${student.name}</td>
<td>${student.email}</td>
<td>${student.contact}</td>
<td>${student.location}</td>

<td>
<a href="deleteStudent?id=${student.id}"
   class="btn-delete"
   onclick="return confirmDelete()">
   Debarred
</a>
</td>

<td>${student.createdDate}</td>

</tr>
</c:forEach>

</tbody>

</table>
</div>

</div>
</div>

<!-- ===== SCRIPT ===== -->
<script>
function confirmDelete(){
    return confirm("Are you sure you want to delete this student?");
}
</script>

</body>
</html>