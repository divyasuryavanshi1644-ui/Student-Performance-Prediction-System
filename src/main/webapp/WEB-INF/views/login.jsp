<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<style>
.modal {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.5);
    display: flex;
    justify-content: center;
    align-items: center;
}

.modal-content {
    background: white;
    padding: 20px;
    border-radius: 8px;
    position: relative;
    width: 300px;
}

.close-btn {
    position: absolute;
    top: 10px;
    right: 15px;
    font-size: 30px;
    cursor: pointer;
}
</style>

</head>

<body>

<div class="modal" id="loginModal">
   <div class="modal-content">

    <span class="close-btn" onclick="closeLogin()">&times;</span>

    <!-- ✅ ERROR MESSAGE -->
    <c:if test="${not empty error}">
        <div style="
            color:#ff4d4d;
            background:#1f1f1f;
            padding:10px;
            border-radius:6px;
            margin-bottom:15px;
            text-align:center;
            font-weight:bold;
        ">
            ${error}
        </div>
    </c:if>

    <form method="post" action="${pageContext.request.contextPath}/login">

        <input type="text" name="username" placeholder="username" /><br><br>

        <input type="password" name="password" placeholder="password" /><br><br>

        <button type="submit">Login</button>

    </form>

   </div>
</div>

</body>
</html>