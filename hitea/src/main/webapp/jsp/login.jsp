<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>企业员工管理系统 - 登录</title>
<link rel="stylesheet" href="${pageContext.request.contextPath }/css/style.css">
</head>
<body>
    <div class="login-box">
        <h2>员工登录</h2>
        <% if (request.getAttribute("msg") != null) { %>
            <div class="msg"><%= request.getAttribute("msg") %></div>
        <% } %>
        <form action="${pageContext.request.contextPath }/login" method="post">
            <div class="login-item">
                <label>账号：</label>
                <input type="text" name="username" required>
            </div>
            <div class="login-item">
                <label>密码：</label>
                <input type="password" name="password" required>
            </div>
            <button type="submit" class="login-btn">登录</button>
        </form>
    </div>
</body>
</html>