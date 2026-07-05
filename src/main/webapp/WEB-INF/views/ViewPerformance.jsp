<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Performance</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    margin:0;
    color:#fff;
    background:transparent;
    font-family:'Segoe UI',sans-serif;
    overflow-x:hidden;
}

/* VIDEO BACKGROUND */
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
    background:rgba(11,15,20,.82);
    z-index:-1;
}
.container{
    max-width:1100px;
    margin:40px auto;
}

h2{
    text-align:center;
    color:#38bdf8;
    font-size:34px;
    font-weight:bold;
    margin-bottom:35px;
}

.card-box{
    width:60%;
    margin:auto;
    margin-bottom:30px;
    padding:25px;

    background:rgba(15,23,42,.82);
    backdrop-filter:blur(18px);

    border:1px solid rgba(56,189,248,.35);
    border-left:5px solid #38bdf8;
    border-radius:18px;

    box-shadow:
        0 0 20px rgba(56,189,248,.18),
        0 0 35px rgba(56,189,248,.10);

    transition:.35s;
}

.card-box:hover{
    transform:translateY(-6px);
    box-shadow:
        0 0 30px rgba(56,189,248,.25),
        0 0 45px rgba(56,189,248,.15);
}

.student-name{
    font-size:24px;
    font-weight:bold;
    color:#38bdf8;
    margin-bottom:20px;
    display:flex;
    align-items:center;
    gap:10px;
}

.student-name::before{
    content:"🎓";
    font-size:26px;
}

.record{
    background:rgba(30,41,59,.75);
    border-left:4px solid #38bdf8;
    margin-bottom:12px;
    padding:14px 18px;
    border-radius:10px;
    transition:.3s;
}

.record:hover{
    background:rgba(56,189,248,.12);
}

.record b{
    color:#7dd3fc;
}

.extra-records{
    display:none;
    animation:fade .4s;
}

.extra-records.show{
    display:block;
}

@keyframes fade{
from{
opacity:0;
transform:translateY(-10px);
}
to{
opacity:1;
transform:translateY(0);
}
}

.toggle-btn{
    width:100%;
    margin-top:18px;
    padding:12px;
    border:none;
    border-radius:10px;
    background:#38bdf8;
    color:#0f172a;
    font-size:16px;
    font-weight:bold;
    transition:.3s;
}

.toggle-btn:hover{
    background:#0ea5e9;
    color:white;
}

hr{
    border:0;
    border-top:1px solid #475569;
    margin:20px 0;
}

@media(max-width:768px){

.container{
width:95%;
}

.card-box{
padding:18px;
}

.student-name{
font-size:20px;
}

.record{
padding:12px;
}

}
.search-box{
    width:420px;
    margin:0 auto 30px;
}

.search-box input{
    background:rgba(15,23,42,.82);
    backdrop-filter:blur(10px);
    color:white;
    border:2px solid #38bdf8;
    border-radius:10px;
    padding:12px;
}

.search-box input::placeholder{
    color:#94a3b8;
}

.search-box input:focus{
    background:#1e293b;
    color:white;
    border-color:#0ea5e9;
    box-shadow:0 0 12px rgba(56,189,248,.4);
    outline:none;
}
</style>

</head>

<body>
<body>

<!-- BACKGROUND VIDEO -->
<video autoplay muted loop class="video-bg">
    <source src="${pageContext.request.contextPath}/resources/videos/teachdash.mp4" type="video/mp4">
</video>

<div class="container">
<div class="container">

<c:choose>

<c:when test="${mode eq 'STUDENT'}">
<h2>My Performance</h2>
</c:when>

<c:when test="${mode eq 'ADMIN'}">
<h2>All Students Performance</h2>
</c:when>

<c:otherwise>
<h2>Student Performance</h2>
</c:otherwise>

</c:choose>
<c:if test="${mode ne 'STUDENT'}">

<div class="search-box">
    <input
        type="text"
        id="searchStudent"
        class="form-control"
        placeholder="🔍 Search Student..."
        onkeyup="searchStudent()">
</div>

</c:if>

<c:forEach var="entry" items="${groupedPerformances}">

    <c:set var="records" value="${entry.value}" />

    <div class="card-box">

        <!-- Latest Record -->
        <c:forEach var="p" items="${records}" begin="0" end="0">

            <div class="student-name">${p.name}</div>

            <div class="record"><b>Date :</b> ${p.performance_date}</div>

            <div class="record"><b>Attendance :</b> ${p.attendance}</div>

            <div class="record"><b>Study Hours :</b> ${p.study_hours}</div>

            <div class="record"><b>Assessment :</b> ${p.assessment}</div>

            <div class="record"><b>Participation :</b> ${p.participation}</div>

            <div class="record"><b>Percentage :</b> ${p.percentage}%</div>

        </c:forEach>


        <!-- Older Records -->
        <c:if test="${fn:length(records) > 1}">

            <div class="extra-records">

                <c:forEach var="p" items="${records}" begin="1">

                    <hr>

                    <div class="record"><b>Date :</b> ${p.performance_date}</div>

                    <div class="record"><b>Attendance :</b> ${p.attendance}</div>

                    <div class="record"><b>Study Hours :</b> ${p.study_hours}</div>

                    <div class="record"><b>Assessment :</b> ${p.assessment}</div>

                    <div class="record"><b>Participation :</b> ${p.participation}</div>

                    <div class="record"><b>Percentage :</b> ${p.percentage}%</div>

                </c:forEach>

            </div>

            <button class="toggle-btn" onclick="toggleRecords(this)">
                See More
            </button>

        </c:if>

    </div>

</c:forEach>

</div>

<script>

function toggleRecords(btn){

    let extra=btn.previousElementSibling;

    if(extra.classList.contains("show")){

        extra.classList.remove("show");
        btn.innerHTML="See More";

    }else{

        extra.classList.add("show");
        btn.innerHTML="See Less";

    }

}

function searchStudent(){

    let input = document.getElementById("searchStudent");

    if(input == null){
        return;
    }

    let filter = input.value.toUpperCase();

    let cards = document.getElementsByClassName("card-box");

    for(let i=0;i<cards.length;i++){

        let name = cards[i]
            .getElementsByClassName("student-name")[0]
            .innerText
            .toUpperCase();

        if(name.indexOf(filter) > -1){

            cards[i].style.display = "";

        }else{

            cards[i].style.display = "none";

        }

    }

}

</script>

</body>
</html>