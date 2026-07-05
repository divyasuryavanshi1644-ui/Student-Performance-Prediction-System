<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Edit Teacher</title>
<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

/* ================= BODY ================= */

body{
    background:transparent;
    padding:25px;
}

/* ================= FORM CARD ================= */

.form-card{

    width:100%;
    max-width:520px;

    margin:10px auto;

    padding:28px;

    background:rgba(15,23,42,.72);

    backdrop-filter:blur(18px);

    border:1px solid rgba(56,189,248,.45);

    border-radius:18px;

    box-shadow:
    0 0 18px rgba(56,189,248,.18),
    0 0 35px rgba(56,189,248,.12);

    animation:fadeIn .4s ease;

    color:white;

}

/* ================= HEADER ================= */

.form-header{

    display:flex;

    justify-content:space-between;

    align-items:center;

    margin-bottom:20px;

}

.form-header h2{

    margin:0;

    font-size:24px;

    font-weight:700;

    color:#38bdf8;

    text-shadow:0 0 10px #38bdf8;

}

/* ================= CLOSE ================= */

.close-btn{

    width:38px;

    height:38px;

    display:flex;

    justify-content:center;

    align-items:center;

    border-radius:50%;

    cursor:pointer;

    color:#38bdf8;

    background:rgba(255,255,255,.05);

    border:1px solid rgba(56,189,248,.35);

    transition:.35s;

}

.close-btn:hover{

    background:#38bdf8;

    color:#0f172a;

    transform:rotate(90deg);

    box-shadow:0 0 18px #38bdf8;

}

/* ================= LABEL ================= */

label{

    display:block;

    margin-top:14px;

    margin-bottom:6px;

    color:#e2e8f0;

    font-size:14px;

    font-weight:600;

}

/* ================= INPUT ================= */

input,
select{

    width:100%;

    padding:11px 14px;

    border-radius:10px;

    border:1px solid rgba(56,189,248,.35);

    background:rgba(15,23,42,.78);

    color:white;

    transition:.3s;

}

/* Placeholder */

input::placeholder{

    color:#94a3b8;

}

/* Focus */

input:focus,
select:focus{

    outline:none;

    border-color:#38bdf8;

    background:rgba(15,23,42,.9);

    box-shadow:0 0 16px rgba(56,189,248,.45);

}

/* Dropdown */

select option{

    background:#0f172a;

    color:white;

}

/* ================= BUTTON ================= */

.update-btn{

    width:100%;

    margin-top:25px;

    padding:12px;

    border:none;

    border-radius:10px;

    background:linear-gradient(90deg,#38bdf8,#0ea5e9);

    color:#0f172a;

    font-size:16px;

    font-weight:700;

    transition:.35s;

}

.update-btn:hover{

    transform:translateY(-2px);

    box-shadow:0 0 22px rgba(56,189,248,.65);

}

/* ================= ERROR ================= */

.error{

    color:#ff7b7b;

    font-size:12px;

    margin-top:4px;

}

/* ================= SCROLL ================= */

::-webkit-scrollbar{

    width:8px;

}

::-webkit-scrollbar-thumb{

    background:#38bdf8;

    border-radius:20px;

}

/* ================= ANIMATION ================= */

@keyframes fadeIn{

from{

opacity:0;

transform:translateY(25px);

}

to{

opacity:1;

transform:translateY(0);

}

}

</style>

<script>
function validateEditTeacherForm(){

    let valid = true;

    document.querySelectorAll(".error").forEach(e=>{
        e.textContent="";
    });

    const name=document.getElementById("name").value.trim();
    const email=document.getElementById("email").value.trim();
    const contact=document.getElementById("contact").value.trim();
    const experience=document.getElementById("experience").value.trim();
    const subject=document.getElementById("subject_id").value;

    const nameRegex=/^[a-zA-Z\s]{2,50}$/;

    if(!nameRegex.test(name)){
        document.getElementById("nameError").textContent="Enter valid name";
        valid=false;
    }

    const emailRegex=/^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    if(!emailRegex.test(email)){
        document.getElementById("emailError").textContent="Enter valid email";
        valid=false;
    }

    const contactRegex=/^\d{10}$/;

    if(!contactRegex.test(contact)){
        document.getElementById("contactError").textContent="Enter valid 10 digit contact";
        valid=false;
    }

    if(experience==="" || experience<0){
        document.getElementById("experienceError").textContent="Enter valid experience";
        valid=false;
    }

    if(subject===""){
        document.getElementById("subjectError").textContent="Select subject";
        valid=false;
    }

    return valid;
}

</script>

</head>

<body>

<div class="form-card">

    <div class="form-header">

        <h2>Edit Teacher</h2>

        <span class="close-btn"
              onclick="parent.closeEditModal()">✕</span>

    </div>

    <form action="updateteacher"
          method="post"
          target="_top"
          onsubmit="parent.closeEditModal(); return validateEditTeacherForm()">

        <input type="hidden"
               name="id"
               value="${teacher.id}">

        <!-- Name -->

        <label>Name</label>

        <input
            type="text"
            id="name"
            name="name"
            value="${teacher.name}"
            class="form-control">

        <div class="error" id="nameError"></div>

        <!-- Email -->

        <label>Email</label>

        <input
            type="text"
            id="email"
            name="email"
            value="${teacher.email}"
            class="form-control">

        <div class="error" id="emailError"></div>

        <!-- Contact -->

        <label>Contact</label>

        <input
            type="text"
            id="contact"
            name="contact"
            value="${teacher.contact}"
            class="form-control">

        <div class="error" id="contactError"></div>

        <!-- Experience -->

        <label>Experience</label>

        <input
            type="number"
            id="experience"
            name="experience"
            value="${teacher.experience}"
            class="form-control">

        <div class="error" id="experienceError"></div>

        <!-- Subject -->

        <label>Subject</label>

        <select id="subject_id"
                name="subject_id"
                class="form-control">
                <c:forEach var="s" items="${subjects}">

    <c:choose>

        <c:when test="${teacher.subject_id == s.id}">
            <option value="${s.id}" selected>
                ${s.subjectName}
            </option>
        </c:when>

        <c:otherwise>
            <option value="${s.id}">
                ${s.subjectName}
            </option>
        </c:otherwise>

    </c:choose>

</c:forEach>

        </select>

        <div class="error" id="subjectError"></div>

        <button type="submit"
                class="btn update-btn">
            <i class="bi bi-check-circle-fill"></i>
            Update Teacher
        </button>

    </form>

</div>

</body>
</html>