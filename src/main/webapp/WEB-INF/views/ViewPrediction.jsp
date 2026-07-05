<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Predictions</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">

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

/* ================= CARD ================= */
.card{
    width:95%;
    max-width:1100px;

    margin:60px auto 40px auto;

    background:rgba(15,23,42,.82) !important;
    backdrop-filter:blur(18px);

    border:1px solid rgba(56,189,248,.35);
    border-radius:18px;

    padding:25px;

    box-shadow:
        0 0 20px rgba(56,189,248,.18),
        0 0 35px rgba(56,189,248,.10);
}

/* ================= TITLE ================= */

.card h3{
    text-align:center;
    margin-bottom:30px;

    color:#38bdf8;
    font-size:30px;
    font-weight:700;

    text-shadow:0 0 15px rgba(56,189,248,.6);
}

/* ================= TABLE ================= */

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

/* ================= SCORE COLORS ================= */

.score-high{
    color:#22c55e;
    font-weight:700;
}

.score-medium{
    color:#facc15;
    font-weight:700;
}

.score-low{
    color:#ef4444;
    font-weight:700;
}

/* ================= TABLE SCROLL ================= */

.table-responsive{
    border-radius:14px;
    overflow:auto;
}

/* ================= SCROLLBAR ================= */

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

/* ================= RESPONSIVE ================= */

@media(max-width:768px){

.card{
    width:97%;
    padding:18px;
}

.card h3{
    font-size:24px;
}

.table th,
.table td{
    font-size:13px;
    padding:10px;
}

}</style>
</head>
<body>

<!-- BACKGROUND VIDEO -->
<video autoplay muted loop class="video-bg">
    <source src="${pageContext.request.contextPath}/resources/videos/teachdash.mp4" type="video/mp4">
</video>

<div class="card shadow-lg">

    <h3>📊 Student Predictions</h3>
    
    <div class="table-responsive">
        <table class="table table-bordered table-striped mb-0 text-center">
            <thead>
                <tr>
                    <th>PID</th>
                    <th>Student Name</th>
                    <th>Month</th>
                    <th>Predicted Percentage</th>
                    <th>Created At</th>
                </tr>
            </thead> 
            <tbody>
                <c:forEach var="p" items="${predictions}">
                    <tr>
                        <td>${p.prediction_id}</td>
                        <td>${p.name}</td>
                        <td>${p.month}</td>
                        <td>
                            <c:choose>
                                <c:when test="${p.predicted_score >= 80}">
                                    <span class="score-high">${p.predicted_score}%</span>
                                </c:when>
                                <c:when test="${p.predicted_score >= 50}">
                                    <span class="score-medium">${p.predicted_score}%</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="score-low">${p.predicted_score}%</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>${p.created_at}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

</div>

</body>
</html>