<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Add Performance</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
	<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
</head>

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
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:rgba(11,15,20,.80);
    color:#fff;
}

/* ================= POPUP ================= */

.popup-container{
    width:100%;
    display:flex;
    justify-content:center;
    align-items:center;
    padding:30px;
}

/* ================= CARD ================= */

.form-card{

    width:100%;
    max-width:520px;

    background:rgba(15,23,42,.88);
    backdrop-filter:blur(18px);

    border:1px solid rgba(56,189,248,.35);
    border-radius:18px;

    padding:30px;

    box-shadow:
        0 0 20px rgba(56,189,248,.18),
        0 0 40px rgba(56,189,248,.10);

    animation:popup .35s ease;
}

/* ================= HEADER ================= */

.form-header{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:22px;
}

.form-header h2{
    margin:0;
    color:#38bdf8;
    font-size:28px;
    font-weight:700;
    text-shadow:0 0 12px rgba(56,189,248,.45);
}

/* ================= CLOSE ================= */

.close-btn{

    width:36px;
    height:36px;

    border-radius:50%;

    display:flex;
    justify-content:center;
    align-items:center;

    cursor:pointer;

    font-size:18px;
    font-weight:bold;

    background:rgba(56,189,248,.15);
    color:#38bdf8;

    transition:.3s;
}

.close-btn:hover{

    background:#38bdf8;
    color:#0f172a;
    transform:rotate(90deg);
}

/* ================= LABEL ================= */

label{

    display:block;
    margin-bottom:8px;

    color:#e2e8f0;
    font-weight:600;
}

/* ================= INPUT ================= */

.form-control{

    background:rgba(15,23,42,.95);
    border:1px solid rgba(56,189,248,.30);

    color:#fff;

    border-radius:10px;

    padding:12px 14px;

    transition:.3s;
}

.form-control::placeholder{
    color:#94a3b8;
}

.form-control:focus{

    background:rgba(15,23,42,.98);

    border-color:#38bdf8;

    color:#fff;

    box-shadow:0 0 14px rgba(56,189,248,.35);
}

/* remove browser arrows glow */

.form-control::-webkit-inner-spin-button,
.form-control::-webkit-outer-spin-button{
    opacity:1;
}

/* ================= SPACING ================= */

.mb-2{
    margin-bottom:18px !important;
}

/* ================= BUTTON ================= */

.submit-btn{

    margin-top:10px;

    width:100%;

    padding:12px;

    border:none;

    border-radius:10px;

    background:linear-gradient(90deg,#38bdf8,#0ea5e9);

    color:#0f172a;

    font-weight:700;

    font-size:16px;

    transition:.3s;
}

.submit-btn:hover{

    transform:translateY(-2px);

    box-shadow:0 0 18px rgba(56,189,248,.5);

    background:linear-gradient(90deg,#0ea5e9,#38bdf8);

    color:#0f172a;
}

/* ================= MESSAGE ================= */

.msg{

    text-align:center;

    color:#22c55e;

    font-weight:600;

    margin-bottom:18px;
}

/* ================= ERROR ================= */

.error{

    color:#f87171;

    font-size:13px;

    margin-top:5px;
}

/* ================= ANIMATION ================= */

@keyframes popup{

from{

    opacity:0;
    transform:translateY(20px) scale(.95);

}

to{

    opacity:1;
    transform:translateY(0) scale(1);

}

}

/* ================= RESPONSIVE ================= */

@media(max-width:576px){

.form-card{

    padding:22px;
}

.form-header h2{

    font-size:24px;
}

}
</style>

<script>

function validatePerformance(){

let valid=true;

document.querySelectorAll('.error').forEach(e=>e.textContent='');

const attendance=document.getElementById("attendance").value.trim();
const study_hours=document.getElementById("study_hours").value.trim();
const assessment=document.getElementById("assessment").value.trim();
const participation=document.getElementById("participation").value.trim();
const percentage=document.getElementById("percentage").value.trim();

if(attendance==="" || attendance<0 || attendance>100){
document.getElementById("attendanceError").textContent="Enter attendance 0-100";
valid=false;
}

if(study_hours==="" || study_hours<0){
document.getElementById("studyHoursError").textContent="Enter valid study hours";
valid=false;
}

if(assessment==="" || assessment<0 || assessment>100){
document.getElementById("assessmentError").textContent="Enter assessment 0-100";
valid=false;
}

if(participation==="" || participation<0 || participation>10){
document.getElementById("participationError").textContent="Enter participation 0-10";
valid=false;
}

if(percentage==="" || percentage<0 || percentage>100){
document.getElementById("percentageError").textContent="Enter percentage 0-100";
valid=false;
}

return valid;

}

</script>



<body>

<div class="popup-container">

    <div class="form-card">

        <div class="form-header">
            <h2>Add Student Performance</h2>

            <span class="close-btn"
                  onclick="window.history.back()">
                ✕
            </span>
        </div>

        <c:if test="${not empty msg}">
            <div class="alert alert-success text-center">
                ${msg}
            </div>
        </c:if>

        <form:form method="post"
                   modelAttribute="performance"
                   onsubmit="return validatePerformance()">

            <form:hidden path="student_id"/>

            <div class="mb-3">
                <label>Attendance (%)</label>

                <form:input
                    path="attendance"
                    id="attendance"
                    type="number"
                    cssClass="form-control"
                    placeholder="Enter Attendance"/>

                <div class="error" id="attendanceError"></div>
            </div>

            <div class="mb-3">
                <label>Study Hours</label>

                <form:input
                    path="study_hours"
                    id="study_hours"
                    type="number"
                    cssClass="form-control"
                    placeholder="Enter Study Hours"/>

                <div class="error" id="studyHoursError"></div>
            </div>

            <div class="mb-3">
                <label>Assessment Score</label>

                <form:input
                    path="assessment"
                    id="assessment"
                    type="number"
                    cssClass="form-control"
                    placeholder="Enter Assessment Score"/>

                <div class="error" id="assessmentError"></div>
            </div>

            <div class="mb-3">
                <label>Participation</label>

                <form:input
                    path="participation"
                    id="participation"
                    type="number"
                    cssClass="form-control"
                    placeholder="Enter Participation"/>

                <div class="error" id="participationError"></div>
            </div>

            <div class="mb-4">
                <label>Overall Percentage</label>

                <form:input
                    path="percentage"
                    id="percentage"
                    type="number"
                    cssClass="form-control"
                    placeholder="Enter Percentage"/>

                <div class="error" id="percentageError"></div>
            </div>

            <button type="submit"
                    class="btn submit-btn">
                <i class="bi bi-check-circle-fill"></i>
                Save Performance
            </button>

        </form:form>

    </div>

</div>

</body>
</html>