<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Admin Dashboard - BrainlyEdu</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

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
	color:white;
	overflow:hidden;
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

/* OVERLAY */
body::before{
	content:"";
	position:fixed;
	inset:0;
	background:rgba(11,15,20,.70);
	z-index:-1;
}

/* ================= MENU TOGGLE ================= */
#menu-toggle{
	display:none;
}

/* ================= NAVBAR (Teacher style) ================= */
.navbar-admin{
	position:fixed;
	top:0;
	left:0;
	width:100%;
	height:60px;
	z-index:1100;

	background:linear-gradient(to right,#0b0f14,#121826);

	display:flex;
	align-items:center;
	justify-content:space-between;

	padding:0 20px;
}

/* MENU ICON */
.menu-toggle{
	font-size:26px;
	color:#38bdf8;
	cursor:pointer;
}

/* LOGO */
.logo{
	color:white;
	font-size:28px;
	font-weight:bold;
}

.edu{
	color:#00c6ff;
}

/* PROFILE */
.admin-box{
	position:relative;
	cursor:pointer;
}

.admin-box i{
	font-size:24px;
	color:#38bdf8;
}

/* DROPDOWN */
.dropdown-menu-custom{
	position:absolute;
	right:0;
	top:40px;
	background:#1e293b;
	border-radius:8px;
	display:none;
	min-width:160px;
}

.dropdown-menu-custom a{
	display:block;
	padding:10px;
	color:white;
	text-decoration:none;
}

.dropdown-menu-custom a:hover{
	background:#334155;
}

/* ================= SIDEBAR (Teacher style) ================= */
#sidebar{
	position:fixed;
	top:60px;
	left:-250px;
	width:250px;
	height:calc(100vh - 60px);
	background:linear-gradient(to right,#0b0f14,#121826);
	padding-top:20px;
	transition:0.3s;
	z-index:1000;
}

#menu-toggle:checked ~ #sidebar{
	left:0;
}

#sidebar a{
	display:block;
	padding:12px 20px;
	color:#cbd5e1;
	text-decoration:none;
	transition:.2s;
}

#sidebar a:hover{
	background:#1e293b;
	color:#38bdf8;
}

/* ================= MAIN ================= */
.main-content{
	margin-top:60px;
	height:calc(100vh - 60px);
	transition:.3s;
}

#menu-toggle:checked ~ .main-content{
	margin-left:250px;
}

.main-content iframe{
	width:100%;
	height:100%;
	border:none;
	display:block;
}

/* ================= FOOTER ================= */
.footer{
	text-align:center;
	padding:10px;
	background:#0b0f14;
	color:#94a3b8;
}

</style>
</head>

<body>

<!-- BACKGROUND VIDEO -->
<video autoplay muted loop class="video-bg">
	<source src="${pageContext.request.contextPath}/resources/videos/videoad.mp4">
</video>

<input type="checkbox" id="menu-toggle">

<!-- ================= NAVBAR ================= -->
<nav class="navbar-admin">

	<label for="menu-toggle" class="menu-toggle">
		<i class="bi bi-list"></i>
	</label>

	<div class="logo">
		Brainly<span class="edu">Edu</span>
	</div>

	<div class="admin-box" onclick="toggleDropdown()">
		<i class="bi bi-person-circle"></i>

		<div class="dropdown-menu-custom" id="dropdown">

			<a href="#" onclick="openAdminEditModal()">Edit Profile</a>

			<a href="${pageContext.request.contextPath}/logout">Logout</a>

		</div>
	</div>

</nav>

<!-- ================= SIDEBAR (NO CHANGES TO LINKS) ================= -->
<div id="sidebar">

<h5 class="text-center mb-4">Admin Panel</h5>

<a href="${pageContext.request.contextPath}/welcome" target="content-frame">
<i class="bi bi-speedometer2"></i> Dashboard
</a>

<a href="${pageContext.request.contextPath}/addteacher" target="content-frame">
<i class="bi bi-person-plus"></i> Add Teacher
</a>

<a href="${pageContext.request.contextPath}/viewteachers" target="content-frame">
<i class="bi bi-people"></i> View Teachers
</a>

<a href="${pageContext.request.contextPath}/admin/viewStudent" target="content-frame">
<i class="bi bi-mortarboard"></i> Students
</a>

<a href="${pageContext.request.contextPath}/admin/viewPerformance" target="content-frame">
<i class="bi bi-bar-chart"></i> Performance
</a>

<a href="${pageContext.request.contextPath}/admin/predictStudent" target="content-frame">
<i class="bi bi-cpu"></i> Predict Student
</a>

<a href="${pageContext.request.contextPath}/admin/viewPredictions" target="content-frame">
<i class="bi bi-graph-up-arrow"></i> View Predictions
</a>

<a href="${pageContext.request.contextPath}/">
<i class="bi bi-box-arrow-right"></i> Logout
</a>

</div>

<!-- ================= MAIN ================= -->
<div class="main-content">

	<iframe name="content-frame"
		src="${pageContext.request.contextPath}/welcome"></iframe>

</div>

<!-- ================= FOOTER ================= -->
<div class="footer">
© 2026 BrainlyEdu
</div>

<!-- ================= SCRIPT ================= -->
<script>

/* AUTO CLOSE SIDEBAR LIKE TEACHER DASHBOARD */
document.querySelectorAll("#sidebar a").forEach(function(link){
	link.addEventListener("click",function(){
		document.getElementById("menu-toggle").checked=false;
	});
});

/* DROPDOWN */
function toggleDropdown(){
	let d=document.getElementById("dropdown");
	d.style.display = d.style.display==="block"?"none":"block";
}

window.onclick=function(e){
	if(!e.target.closest(".admin-box")){
		document.getElementById("dropdown").style.display="none";
	}
}

</script>

</body>
</html>