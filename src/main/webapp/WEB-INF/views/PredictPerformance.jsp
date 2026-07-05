<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Predict Student</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style> /* BODY */
/* ================= RESET ================= */
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Segoe UI', sans-serif;
}

/* ================= BODY ================= */
body {
	margin: 0;
	color: white;
	overflow: hidden;
}

/* ================= VIDEO ================= */
.video-bg {
	position: fixed;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	object-fit: cover;
	z-index: -2;
}

/* ================= OVERLAY ================= */
body::before {
	content: "";
	position: fixed;
	inset: 0;
	background: rgba(11, 15, 20, .75);
	z-index: -1;
}

/* ================= CENTER ================= */
.wrapper {
	height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
}

/* ================= CARD ================= */
.card-box {
	width: 430px;
	background: rgba(15, 23, 42, .78);
	backdrop-filter: blur(18px);
	border: 1px solid rgba(56, 189, 248, .45);
	border-radius: 18px;
	padding: 28px;
	box-shadow: 0 0 18px rgba(56, 189, 248, .18), 0 0 35px
		rgba(56, 189, 248, .12);
	position: relative;
	animation: fadeIn .45s ease;
}

/* ================= TITLE ================= */
.title {
	text-align: center;
	font-size: 24px;
	font-weight: 700;
	color: #38bdf8;
	text-shadow: 0 0 12px rgba(56, 189, 248, .7);
	margin-bottom: 25px;
}

/* ================= CLOSE BUTTON ================= */
.close-btn {
	position: absolute;
	top: 15px;
	right: 18px;
	width: 36px;
	height: 36px;
	border-radius: 50%;
	display: flex;
	justify-content: center;
	align-items: center;
	cursor: pointer;
	color: #38bdf8;
	border: 1px solid rgba(56, 189, 248, .4);
	background: rgba(255, 255, 255, .05);
	transition: .35s;
}

.close-btn:hover {
	background: #38bdf8;
	color: #0f172a;
	transform: rotate(90deg);
	box-shadow: 0 0 18px #38bdf8;
}

/* ================= LABEL ================= */
label {
	color: #e2e8f0;
	font-weight: 600;
	margin-bottom: 8px;
}

/* ================= SELECT ================= */
.form-select {
	background: rgba(15, 23, 42, .9);
	color: white;
	border: 1px solid rgba(56, 189, 248, .4);
	border-radius: 10px;
}

.form-select:focus {
	background: rgba(15, 23, 42, .95);
	color: white;
	border-color: #38bdf8;
	box-shadow: 0 0 16px rgba(56, 189, 248, .45);
}

.form-select option {
	background: #0f172a;
	color: white;
}

/* ================= BUTTON ================= */
.btn-custom {
	background: linear-gradient(90deg, #38bdf8, #0ea5e9);
	color: #0f172a;
	border: none;
	border-radius: 10px;
	padding: 11px;
	font-weight: 700;
	transition: .35s;
}

.btn-custom:hover {
	transform: translateY(-2px);
	box-shadow: 0 0 22px rgba(56, 189, 248, .65);
}

/* ================= RESULT ================= */
.result-box {
	margin-top: 22px;
	padding: 18px;
	border-radius: 14px;
	background: rgba(15, 23, 42, .85);
	border: 1px solid rgba(56, 189, 248, .35);
	text-align: center;
	box-shadow: 0 0 18px rgba(56, 189, 248, .15);
}

.result-box h6 {
	color: #94a3b8;
	margin-bottom: 10px;
}

.result-box h3 {
	color: #38bdf8;
	font-size: 32px;
	font-weight: 700;
	text-shadow: 0 0 12px rgba(56, 189, 248, .7);
}

/* ================= ERROR ================= */
.text-danger {
	color: #ff7b7b !important;
	font-weight: 600;
}

/* ================= ANIMATION ================= */
@
keyframes fadeIn {from { opacity:0;
	transform: translateY(25px) scale(.95);
}

to {
	opacity: 1;
	transform: translateY(0) scale(1);
}
}
</style>
</head>
<body>
	<!-- VIDEO -->
	<video autoplay muted loop class="video-bg">
		<source
			src="${pageContext.request.contextPath}/resources/videos/teachdash.mp4">
	</video>
	<div class="wrapper">
		<div class="card-box">
			<!-- CLOSE -->
			<span class="close-btn" onclick="closeModal()">❌</span>
			<div class="title">
				<span style="font-size: 28px;">🎓</span> Student Performance
				Prediction
			</div>
			<form action="predictAuto" method="post">
				<div class="mb-3">

					<select name="studentId" class="form-select" required>

						<option value="" selected disabled>👤 Select Student</option>

						<c:forEach var="s" items="${students}">
							<option value="${s.id}">${s.name}</option>
						</c:forEach>

					</select>

				</div>
				<div class="d-grid">
					<button type="submit" class="btn btn-custom w-100">
						<i class="fas fa-chart-line me-2"></i> Predict Performance
					</button>
				</div>
			</form>
			<!-- RESULT -->
			<c:if test="${not empty result}">
				<div class="result-box">
					<h6>📊 Predicted Score</h6>
					<h3>${result}</h3>
				</div>
			</c:if>
			<!-- ERROR -->
			<c:if test="${not empty msg}">
				<div class="result-box text-danger">${msg}</div>
			</c:if>
		</div>
	</div>
	<script>
		function closeModal() {
			if (window.parent && window.parent.closeModal) {
				window.parent.closeModal();
			}
		}
	</script>
</body>
</html>