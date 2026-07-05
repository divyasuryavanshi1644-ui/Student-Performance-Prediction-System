<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Add Student</title>

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    margin:0;
    background:transparent;
    display:flex;
    justify-content:center;
    align-items:flex-start;
    color:#fff;
}

/* ================= CONTAINER ================= */

.container{
    width:100%;
    max-width:470px;
    margin-top:60px;
    padding:30px;
    background:rgba(15,23,42,.82);
    backdrop-filter:blur(18px);
    border:1px solid rgba(56,189,248,.35);
    border-radius:18px;
    box-shadow:0 0 18px rgba(56,189,248,.18),
               0 0 35px rgba(56,189,248,.10);
}

/* ================= HEADER ================= */

.form-header{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:25px;
}

.heading h2{
    margin:0;
    color:#38bdf8;
    font-size:28px;
    font-weight:700;
}

.heading p{
    margin-top:6px;
    color:#94a3b8;
    font-size:14px;
}

.close-btn{
    width:38px;
    height:38px;
    border-radius:50%;
    display:flex;
    justify-content:center;
    align-items:center;
    cursor:pointer;
    color:#38bdf8;
    border:1px solid rgba(56,189,248,.4);
    background:rgba(255,255,255,.05);
    transition:.3s;
}

.close-btn:hover{
    background:#38bdf8;
    color:#0f172a;
    transform:rotate(90deg);
}

/* ================= FORM ================= */

.form-group{
    margin-bottom:18px;
}

label{
    display:block;
    margin-bottom:8px;
    color:#e2e8f0;
    font-size:14px;
    font-weight:600;
}

input{
    width:100%;
    padding:12px 15px;
    border-radius:10px;
    border:1px solid rgba(56,189,248,.35);
    background:rgba(15,23,42,.92);
    color:white;
    font-size:14px;
    transition:.3s;
}

input::placeholder{
    color:#94a3b8;
}

input:focus{
    outline:none;
    border-color:#38bdf8;
    box-shadow:0 0 14px rgba(56,189,248,.45);
}

/* ================= BUTTON ================= */

button{
    width:100%;
    padding:13px;
    margin-top:8px;
    border:none;
    border-radius:10px;
    background:linear-gradient(90deg,#38bdf8,#0ea5e9);
    color:#0f172a;
    font-size:16px;
    font-weight:700;
    cursor:pointer;
    transition:.3s;
}

button:hover{
    transform:translateY(-2px);
    box-shadow:0 0 18px rgba(56,189,248,.55);
}

/* ================= ERROR ================= */

.error{
    margin-top:5px;
    color:#ff7b7b;
    font-size:12px;
}

.msg{
    margin-top:18px;
    text-align:center;
    color:#38bdf8;
    font-weight:600;
}

</style>

<script>

function validateForm(){

    let valid=true;

    document.querySelectorAll(".error").forEach(function(e){
        e.textContent="";
    });

    const name=document.getElementById("name").value.trim();
    const email=document.getElementById("email").value.trim();
    const contact=document.getElementById("contact").value.trim();
    const location=document.getElementById("location").value.trim();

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
        document.getElementById("contactError").textContent="Enter valid 10 digit mobile number";
        valid=false;
    }

    if(location.length<2 || location.length>50){
        document.getElementById("locationError").textContent="Enter valid location";
        valid=false;
    }

    return valid;
}

function closeModal(){

    if(window.parent && window.parent.closeModal){

        window.parent.closeModal();

    }else{

        window.history.back();

    }

}

</script>

</head>

<body>

<div class="container">

    <div class="form-header">

        <div class="heading">

            <h2>Student Registration</h2>

            <p>Fill in the details below</p>

        </div>

        <div class="close-btn" onclick="closeModal()">

            <i class="fas fa-times"></i>

        </div>

    </div>
        <form action="addStudent" method="post" onsubmit="return validateForm()">

        <div class="form-group">
            <label for="name">
                <i class="fas fa-user me-2"></i> Full Name
            </label>

            <input type="text"
                   id="name"
                   name="name"
                   placeholder="Enter student's full name">

            <div class="error" id="nameError"></div>
        </div>

        <div class="form-group">
            <label for="email">
                <i class="fas fa-envelope me-2"></i> Email Address
            </label>

            <input type="email"
                   id="email"
                   name="email"
                   placeholder="Enter email address">

            <div class="error" id="emailError"></div>
        </div>

        <div class="form-group">
            <label for="contact">
                <i class="fas fa-phone me-2"></i> Contact Number
            </label>

            <input type="text"
                   id="contact"
                   name="contact"
                   maxlength="10"
                   placeholder="Enter 10-digit mobile number">

            <div class="error" id="contactError"></div>
        </div>

        <div class="form-group">
            <label for="location">
                <i class="fas fa-location-dot me-2"></i> Location
            </label>

            <input type="text"
                   id="location"
                   name="location"
                   placeholder="Enter city or location">

            <div class="error" id="locationError"></div>
        </div>

        <input type="hidden" name="role_id" value="3">

        <button type="submit">
            <i class="fas fa-user-plus me-2"></i>
            Add Student
        </button>

        <c:if test="${not empty msg}">
            <div class="msg">
                <i class="fas fa-circle-check me-2"></i>
                ${msg}
            </div>
        </c:if>

    </form>

</div>

</body>
</html>