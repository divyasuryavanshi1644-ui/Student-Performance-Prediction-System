<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Student List</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
/* ===========================
        BRAINLY EDU THEME
=========================== */

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

/* BODY */

body{
    margin:0;
    padding:0;
    color:#fff;
    background:transparent;
    overflow-x:hidden;
}

/* VIDEO */

.video-bg{
    position:fixed;
    top:0;
    left:0;
    width:100%;
    height:100%;
    object-fit:cover;
    z-index:-2;
}

/* DARK OVERLAY */

body::before{
    content:"";
    position:fixed;
    inset:0;
    background:rgba(11,15,20,.78);
    backdrop-filter:blur(3px);
    z-index:-1;
}

/* ===========================
            TITLE
=========================== */

h2{
    text-align:center;
    padding-top:25px;
    margin-bottom:30px;
    color:#38bdf8;
    font-size:32px;
    font-weight:700;
    text-shadow:0 0 12px rgba(56,189,248,.55);
}

/* ===========================
         SEARCH BAR
=========================== */

.search-box input{
    background:rgba(15,23,42,.92);
    color:#fff;
    border:1px solid rgba(56,189,248,.35);
    border-radius:12px;
    padding:12px 15px;
    transition:.3s;
}

.search-box input::placeholder{
    color:#94a3b8;
}

.search-box input:focus{
    background:rgba(15,23,42,.98);
    color:#fff;
    border-color:#38bdf8;
    box-shadow:0 0 14px rgba(56,189,248,.45);
}

.search-box .form-control{
    color:#fff;
}

/* ===========================
            BUTTONS
=========================== */

.btn-border{

    border:1px solid #38bdf8;

    color:#38bdf8;

    background:transparent;

    font-weight:600;

    border-radius:10px;

    transition:.35s;
    padding:11px;

}

.btn-border:hover{

    background:#38bdf8;

    color:#0f172a;

    box-shadow:0 0 16px rgba(56,189,248,.45);

}

.btn-border.disabled{

    opacity:.45;

    pointer-events:none;

}

/* ===========================
        STUDENT CARD
=========================== */

.student-card{

    margin-top:35px;

    background:rgba(15,23,42,.82);

    backdrop-filter:blur(18px);

    border:1px solid rgba(56,189,248,.30);

    border-radius:18px;

    padding:45px 20px 20px;

    position:relative;

    color:white;

    transition:.35s;

    box-shadow:0 0 18px rgba(56,189,248,.15);

}

.student-card:hover{

    transform:translateY(-7px);

    border-color:#38bdf8;

    box-shadow:0 0 25px rgba(56,189,248,.35);

}

/* PROFILE ICON */

.profile-icon{

    position:absolute;

    top:-28px;

    left:50%;

    transform:translateX(-50%);

    width:60px;

    height:60px;

    border-radius:50%;

    background:linear-gradient(135deg,#38bdf8,#0ea5e9);

    display:flex;

    align-items:center;

    justify-content:center;

    color:#0f172a;

    font-size:24px;

    box-shadow:0 0 18px rgba(56,189,248,.55);

}

/* ===========================
        TEXT COLORS
=========================== */

.student-card h5{

    color:#38bdf8;

    font-weight:700;

    margin-bottom:18px;

}

.student-card p{

    color:#e2e8f0;

    margin-bottom:8px;

    font-size:14px;

}

.student-card strong{

    color:#ffffff;

}

/* ===========================
          UPDATE MODAL
=========================== */

.modal-overlay{
    position:fixed;
    top:0;
    left:0;
    width:100%;
    height:100%;
    background:rgba(0,0,0,.65);
    backdrop-filter:blur(8px);
    display:none;
    justify-content:center;
    align-items:center;
    z-index:9999;
}

.modal-box{
    width:430px;
    max-width:95%;
    background:rgba(15,23,42,.92);
    backdrop-filter:blur(18px);
    border:1px solid rgba(56,189,248,.35);
    border-radius:18px;
    padding:28px;
    color:#fff;
    box-shadow:0 0 25px rgba(56,189,248,.25);
    animation:fadeIn .3s ease;
}

/* MODAL HEADER */

.modal-header{
    display:flex;
    justify-content:space-between;
    align-items:center;
    border-bottom:1px solid rgba(56,189,248,.20);
    margin-bottom:20px;
    padding-bottom:12px;
}

.modal-header h4{
    margin:0;
    color:#38bdf8;
    font-weight:700;
}

/* CLOSE BUTTON */

.close-btn{
    cursor:pointer;
    font-size:22px;
    color:#38bdf8;
    transition:.3s;
}

.close-btn:hover{
    color:white;
    transform:rotate(90deg);
}

/* ===========================
         FORM LABELS
=========================== */

.modal-box label{
    color:#e2e8f0;
    font-weight:600;
    margin-bottom:6px;
}

/* ===========================
           INPUTS
=========================== */

.modal-box .form-control{
    background:rgba(15,23,42,.95);
    border:1px solid rgba(56,189,248,.35);
    color:white;
    border-radius:10px;
    padding:10px 14px;
}

.modal-box .form-control::placeholder{
    color:#94a3b8;
}

.modal-box .form-control:focus{
    background:rgba(15,23,42,.98);
    color:white;
    border-color:#38bdf8;
    box-shadow:0 0 12px rgba(56,189,248,.45);
}

/* ===========================
         SUBMIT BUTTON
=========================== */

.submit-btn{
    width:100%;
    padding:12px;
    border:none;
    border-radius:10px;
    background:linear-gradient(90deg,#38bdf8,#0ea5e9);
    color:#0f172a;
    font-weight:700;
    transition:.3s;
}

.submit-btn:hover{
    transform:translateY(-2px);
    box-shadow:0 0 18px rgba(56,189,248,.50);
}

/* ===========================
        SCROLLBAR
=========================== */

::-webkit-scrollbar{
    width:8px;
}

::-webkit-scrollbar-track{
    background:#0f172a;
}

::-webkit-scrollbar-thumb{
    background:#38bdf8;
    border-radius:10px;
}

::-webkit-scrollbar-thumb:hover{
    background:#0ea5e9;
}

/* ===========================
          ANIMATION
=========================== */

@keyframes fadeIn{

    from{
        opacity:0;
        transform:translateY(20px) scale(.95);
    }

    to{
        opacity:1;
        transform:translateY(0) scale(1);
    }

}
</style>
</head>

<body>
<video autoplay muted loop class="video-bg">
<source src="${pageContext.request.contextPath}/resources/videos/teachdash.mp4">
</video>

<h2>Student List</h2>

<!-- SEARCH -->
<div class="container mb-4">
<form action="searchstudent" method="get" class="row g-2 justify-content-center search-box">
<div class="col-lg-6">
<input type="text" class="form-control" name="keyword"
placeholder="Search by Name"
value="${keyword != null ? keyword : ''}">
</div>
<div class="col-lg-auto col-6">
<button class="btn btn-border w-100 ">Search</button>
</div>
<div class="col-lg-auto col-6">
<a href="viewStudent" class="btn btn-border w-100">Reset</a>
</div>
</form>
</div>

<!-- STUDENT CARDS -->
<div class="container">
<div class="row g-4">

<c:forEach var="student" items="${students}">
<div class="col-lg-3 col-md-4 col-sm-6">
<div class="student-card">

<div class="profile-icon">
<i class="fa-solid fa-user"></i>
</div>

<h5 class="text-center mt-3">${student.name}</h5>
<p><strong>Email:</strong> ${student.email}</p>
<p><strong>Contact:</strong> ${student.contact}</p>
<p><strong>Location:</strong> ${student.location}</p>

<div class="d-flex gap-2 mt-3">

<!-- UPDATE BUTTON -->
<a href="#"
   class="btn btn-border w-50 ${student.status != 'active' ? 'disabled' : ''}"
   <c:if test="${student.status == 'active'}">
       onclick="openUpdateModal(${student.id}, '${student.name}', '${student.email}', '${student.contact}', '${student.location}')"
   </c:if>>
   Update
</a>

<!-- PERFORMANCE BUTTON -->
<a href="addPerformance?student_id=${student.id}"
   class="btn btn-border w-50 ${student.status != 'active' ? 'disabled' : ''}"
   <c:if test="${student.status != 'active'}">onclick="return false;"</c:if>>
   Performance
</a>

</div>

<div class="mt-2">
<!-- DELETE BUTTON -->
<a href="deleteStudent?id=${student.id}"
   class="btn btn-border w-100 ${student.status != 'active' ? 'disabled' : ''}"
   <c:if test="${student.status != 'active'}">onclick="return false;"</c:if>
   <c:if test="${student.status == 'active'}">onclick="return confirmDelete();"</c:if>>
   Delete
</a>
</div>

<!-- ACTIVATE / DEACTIVATE -->
<div class="mt-2">
<c:choose>
<c:when test="${student.status == 'active'}">
<a href="${pageContext.request.contextPath}/teacher/deactivatestudent?id=${student.id}" class="btn btn-border w-100">
Deactivate
</a>
</c:when>
<c:otherwise>
<a href="${pageContext.request.contextPath}/teacher/activatestudent?id=${student.id}" class="btn btn-border w-100">
Activate
</a>
</c:otherwise>
</c:choose>
</div>

</div>
</div>
</c:forEach>

</div>
</div>

<!-- UPDATE MODAL -->
<div id="updateModal" class="modal-overlay">
<div class="modal-box">
<div class="modal-header">
<h4>Update Student</h4>
<span onclick="closeModal()" class="close-btn">✖</span>
</div>

<form action="updateStudent" method="post">
<input type="hidden" name="id" id="studentId">

<div class="mb-3">
<label>Name</label>
<input type="text" name="name" id="name" class="form-control">
</div>

<div class="mb-3">
<label>Email</label>
<input type="text" name="email" id="email" class="form-control">
</div>

<div class="mb-3">
<label>Contact</label>
<input type="text" name="contact" id="contact" class="form-control">
</div>

<div class="mb-3">
<label>Location</label>
<input type="text" name="location" id="location" class="form-control">
</div>

<button class="btn submit-btn w-100">Update</button>
</form>
</div>
</div>

<script>
function confirmDelete(){
    return confirm("Are you sure you want to delete this student?");
}

function openUpdateModal(id, name, email, contact, location){
    document.getElementById("updateModal").style.display="flex";
    document.getElementById("studentId").value=id;
    document.getElementById("name").value=name;
    document.getElementById("email").value=email;
    document.getElementById("contact").value=contact;
    document.getElementById("location").value=location;
}

function closeModal(){
    document.getElementById("updateModal").style.display="none";
}
</script>

</body>
</html>