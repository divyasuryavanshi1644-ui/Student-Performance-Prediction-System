<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Upload Study Material</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

/* ===== BODY ===== */
body{
    margin:0;
    font-family:'Segoe UI',sans-serif;
    color:white;
    background:transparent;
}

/* VIDEO BG */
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
    z-index:-1;
}

/* CENTER */
.main-wrapper{
    height:100vh;
    display:flex;
    align-items:center;
    justify-content:center;
    padding:20px;
}

/* CARD */
.form-card{
    width:100%;
    max-width:450px;
    padding:30px;

    background:rgba(15,23,42,.82);
    backdrop-filter:blur(18px);

    border:1px solid rgba(56,189,248,.35);
    border-radius:18px;

    box-shadow:
        0 0 20px rgba(56,189,248,.18),
        0 0 35px rgba(56,189,248,.10);

    animation:fadeIn .35s ease;
}

/* HEADING */
h2{
    text-align:center;
    margin-bottom:25px;
    font-size:28px;
    font-weight:700;
    color:#38bdf8;
    text-shadow:0 0 12px rgba(56,189,248,.55);
}

/* LABEL */
.form-label{
    color:#e2e8f0;
    font-weight:600;
    margin-bottom:8px;
}

/* INPUT + SELECT */
.form-control{
    background:rgba(15,23,42,.92);
    border:1px solid rgba(56,189,248,.35);
    color:white;
    border-radius:10px;
    padding:12px;
    transition:.3s;
}

.form-control::placeholder{
    color:#94a3b8;
}

.form-control:focus{
    background:rgba(15,23,42,.96);
    color:white;
    border-color:#38bdf8;
    box-shadow:0 0 14px rgba(56,189,248,.45);
}

/* SELECT OPTIONS */
.form-control option{
    background:#0f172a;
    color:white;
}

/* FILE INPUT */
input[type=file]{
    color:#e2e8f0;
}

/* BUTTON */
.upload-btn{
    width:100%;
    margin-top:12px;
    border:none;
    border-radius:10px;
    padding:12px;

    background:linear-gradient(90deg,#38bdf8,#0ea5e9);
    color:#0f172a;

    font-size:16px;
    font-weight:700;

    transition:.3s;
}

.upload-btn:hover{
    transform:translateY(-2px);
    background:linear-gradient(90deg,#0ea5e9,#38bdf8);
    box-shadow:0 0 18px rgba(56,189,248,.55);
    color:#0f172a;
}

/* SCROLLBAR */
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

/* ANIMATION */
@keyframes fadeIn{
    from{
        opacity:0;
        transform:translateY(20px) scale(.96);
    }
    to{
        opacity:1;
        transform:translateY(0) scale(1);
    }
}
</style>

</head>

<body>

<!-- VIDEO -->
<video autoplay muted loop class="video-bg">
<source src="${pageContext.request.contextPath}/resources/videos/videoad.mp4">
</video>

<div class="main-wrapper">

<div class="form-card">

<h2>Upload Study Material</h2>

<form action="${pageContext.request.contextPath}/uploadMaterial"
method="post"
enctype="multipart/form-data">

<div class="mb-3">

<label class="form-label">Subject</label>

<select name="subject_id" class="form-control" required>

<c:forEach var="s" items="${subjects}">

<option value="${s.id}">
${s.subjectName}
</option>

</c:forEach>

</select>

</div>

<div class="mb-3">

<label class="form-label">Select File</label>

<input type="file"
name="file"
class="form-control"
required>

</div>

<button class="btn upload-btn w-100">
Upload
</button>

</form>

</div>

</div>

</body>
</html>