<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Predict Student Performance</title>
</head>
<body>

<h3>Predict Student Performance</h3>

<form action="${pageContext.request.contextPath}/predict" method="get">
    <label>Student:</label>
    <select name="studentId">
        <c:forEach var="student" items="${students}">
            <option value="${student.id}">${student.name}</option>
        </c:forEach>
    </select>
    <br><br>

    <label>Month:</label>
    <select name="month">
        <option value="2026-03">March</option>
        <option value="2026-04">April</option>
    </select>
    <br><br>

    <button type="submit">Predict</button>
</form>

</body>
</html>