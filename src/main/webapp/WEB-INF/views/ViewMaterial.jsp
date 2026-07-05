<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<title>Study Materials</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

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

/* ================= TITLE ================= */
h2{
    text-align:center;
    padding-top:35px;
    margin-bottom:30px;
    font-size:32px;
    font-weight:700;
    color:#38bdf8;
    text-shadow:0 0 15px rgba(56,189,248,.6);
}

/* ================= TABLE CARD ================= */

.table-card{
    background:rgba(15,23,42,.82);
    backdrop-filter:blur(18px);
    border:1px solid rgba(56,189,248,.35);
    border-radius:18px;
    overflow:hidden;
    box-shadow:
        0 0 20px rgba(56,189,248,.18),
        0 0 35px rgba(56,189,248,.10);
}

/* REMOVE BOOTSTRAP WHITE */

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

/* DOWNLOAD BUTTON */

.file-btn{
    background:linear-gradient(90deg,#38bdf8,#0ea5e9);
    color:#0f172a;
    padding:8px 16px;
    border-radius:10px;
    text-decoration:none;
    font-weight:700;
    transition:.3s;
}

.file-btn:hover{
    color:#0f172a;
    box-shadow:0 0 18px rgba(56,189,248,.5);
}

/* TABLE SCROLL */

.table-responsive{
    border-radius:14px;
    overflow:auto;
    max-height:550px;
}

/* SCROLLBAR */

.table-responsive::-webkit-scrollbar{
    width:8px;
    height:8px;
}

.table-responsive::-webkit-scrollbar-track{
    background:#0f172a;
}

.table-responsive::-webkit-scrollbar-thumb{
    background:#38bdf8;
    border-radius:10px;
}

/* RESPONSIVE */

@media(max-width:768px){

h2{
    font-size:26px;
}

.table th,
.table td{
    font-size:13px;
    padding:10px;
}

.file-btn{
    font-size:13px;
    padding:7px 12px;
}

.table-card{
    padding:12px;
}

}
</style>
</head>

<body>

<video autoplay muted loop class="video-bg">
<source src="${pageContext.request.contextPath}/resources/videos/teachdash.mp4">
</video>

<h2>Study Materials</h2>

<div class="container">
<div class="table-card">
<div class="table-responsive">
<table class="table table-bordered align-middle text-center">
<thead>
<tr>
<th style="width:5%;">PID</th>
<th style="width:20%;">Subject</th>
<th style="width:20%;">File</th>
<th style="width:30%;">Teacher</th>
<th style="width:15%;">Date</th>
</tr>
</thead>

<tbody>
<c:forEach var="m" items="${materials}" varStatus="status">
<tr>
<td>${status.count}</td>
<td>${m.subject_name}</td>
<td>
    <!-- Filename button that is clickable -->
    <a href="${pageContext.request.contextPath}/uploads/study_material/${m.file_name}" 
       target="_blank"
       class="file-btn">Download</a>
</td>
<td>${m.teacher_name}</td>
<td>${m.upload_date}</td>
</tr>
</c:forEach>
</tbody>

</table>
</div>
</div>
</div>

</body>
</html> 