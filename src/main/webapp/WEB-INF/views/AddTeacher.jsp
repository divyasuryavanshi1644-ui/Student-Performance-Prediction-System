<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Add Teacher</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

/*================ BODY ================*/

body{
    margin:0;
    padding:30px;
    font-family:'Segoe UI',sans-serif;
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    position:relative;
    overflow:hidden;
}
.video-bg{
    position:fixed;
    top:0;
    left:0;
    width:100%;
    height:100%;
    object-fit:cover;
    z-index:-2;
}

.video-overlay{
    position:fixed;
    top:0;
    left:0;
    width:100%;
    height:100%;
    background:rgba(0,0,0,.55);
    z-index:-1;
}
/*================ CONTAINER ================*/

.container{

    width:100%;
    max-width:520px;

    padding:30px;

    border-radius:20px;

    background:rgba(15,23,42,.88);

    backdrop-filter:blur(18px);

    border:1px solid rgba(56,189,248,.45);

    box-shadow:
    0 0 20px rgba(56,189,248,.25),
    0 0 60px rgba(0,198,255,.18);

    animation:fadeIn .5s ease;
     position:relative;
    z-index:1;
}

/*================ HEADER ================*/

.form-header{

    display:flex;
    justify-content:center;
    align-items:center;

    position:relative;

    margin-bottom:25px;
}

.form-header h4{

    color:#38bdf8;

    font-size:30px;

    font-weight:bold;

    letter-spacing:1px;

    margin:0;
}

.close-btn{

    position:absolute;

    right:0;

    width:38px;
    height:38px;

    display:flex;
    align-items:center;
    justify-content:center;

    border-radius:50%;

    background:#ef4444;

    color:white;

    cursor:pointer;

    transition:.35s;
}

.close-btn:hover{

    transform:rotate(180deg);

    background:#dc2626;
}

/*================ FORM ================*/

.form-group{

    margin-bottom:18px;
}

label{

    color:#e2e8f0;

    font-weight:600;

    margin-bottom:7px;

    display:block;
}

input,
select{

    width:100%;

    padding:12px 14px;

    border-radius:10px;

    border:1px solid #334155;

    background:#0f172a;

    color:white;

    transition:.3s;
}

input::placeholder{

    color:#94a3b8;
}

input:focus,
select:focus{

    outline:none;

    border-color:#38bdf8;

    box-shadow:0 0 15px rgba(56,189,248,.45);
}

.error{

    margin-top:6px;

    color:#ff6b6b;

    font-size:12px;
}

/*================ BUTTON ================*/

button{

    width:100%;

    margin-top:12px;

    padding:13px;

    border:none;

    border-radius:10px;

    background:linear-gradient(90deg,#00c6ff,#0072ff);

    color:white;

    font-size:16px;

    font-weight:bold;

    cursor:pointer;

    transition:.35s;
}

button:hover{

    transform:translateY(-2px);

    box-shadow:
    0 0 18px #00c6ff,
    0 0 35px rgba(0,198,255,.35);
}

@keyframes fadeIn{

from{

opacity:0;

transform:translateY(20px);
}

to{

opacity:1;

transform:translateY(0);
}

}

</style>

<script>

function validateTeacherForm(){

let valid=true;

document.querySelectorAll(".error").forEach(e=>e.innerHTML="");

const name=document.getElementById("name").value.trim();

const email=document.getElementById("email").value.trim();

const contact=document.getElementById("contact").value.trim();

const experience=document.getElementById("experience").value.trim();

const subject=document.getElementById("subject_id").value;

const nameRegex=/^[a-zA-Z\s]{2,50}$/;

if(!nameRegex.test(name)){

document.getElementById("nameError").innerHTML="Enter valid name";

valid=false;
}

const emailRegex=/^[^\s@]+@[^\s@]+\.[^\s@]+$/;

if(!emailRegex.test(email)){

document.getElementById("emailError").innerHTML="Enter valid email";

valid=false;
}

const contactRegex=/^\d{10}$/;

if(!contactRegex.test(contact)){

document.getElementById("contactError").innerHTML="Enter valid contact";

valid=false;
}

if(experience=="" || experience<0){

document.getElementById("experienceError").innerHTML="Enter valid experience";

valid=false;
}

if(subject==""){

document.getElementById("subjectError").innerHTML="Select subject";

valid=false;
}

return valid;

}

</script>

</head>

<body>
<video autoplay muted loop class="video-bg">
    <source src="${pageContext.request.contextPath}/resources/videos/videoad.mp4" type="video/mp4">
</video>

<div class="video-overlay"></div>

<div class="container">

<div class="form-header">

<h4>
<i class="fas fa-user-plus"></i>
&nbsp;Add Teacher
</h4>

</div>

<form
action="${pageContext.request.contextPath}/addteacher"
method="post"
onsubmit="return validateTeacherForm()">

<div class="form-group">


<input
type="text"
id="name"
name="name"
placeholder="Enter Full Name">

<div class="error" id="nameError"></div>

</div>

<div class="form-group">

<input
type="email"
id="email"
name="email"
placeholder="Enter Email Address">

<div class="error" id="emailError"></div>

</div>

<div class="form-group">

<input
type="text"
id="contact"
name="contact"
placeholder="Enter Mobile Number">

<div class="error" id="contactError"></div>

</div>

<div class="form-group">

<input
type="number"
id="experience"
name="experience"
placeholder="Years of Experience">

<div class="error" id="experienceError"></div>

</div>
<div class="form-group">

    <select id="subject_id" name="subject_id">

        <option value="">Select Subject</option>

        <c:forEach var="s" items="${subjects}">
            <option value="${s.id}">
                ${s.subjectName}
            </option>
        </c:forEach>

    </select>

    <div class="error" id="subjectError"></div>

</div>

<button type="submit">
    <i class="fas fa-plus-circle"></i>
    Add Teacher
</button>

</form>

</div>

</body>
</html>