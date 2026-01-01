<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>老板首页</title>
<link rel="stylesheet" href="${pageContext.request.contextPath }/css/style.css">
<!-- 核心新增1：引入密码修改专属样式 -->
<link rel="stylesheet" href="${pageContext.request.contextPath }/css/change-pwd.css">
</head>
<body>
    <!-- 引入头部 -->
    <jsp:include page="header.jsp">
        <jsp:param name="pageFlag" value="personalInfoPage" />
    </jsp:include>

    <div class="container">
        <h3>欢迎您，${loginEmp.empName }（老板）</h3>
        <div style="margin: 20px 0;">
            <a href="${pageContext.request.contextPath }/jsp/emp_manage.jsp" class="btn btn-primary">员工管理</a>
            <a href="${pageContext.request.contextPath }/jsp/profit.jsp" class="btn btn-success">赢利数据</a>
            <a href="${pageContext.request.contextPath }/jsp/register.jsp" class="btn btn-danger">员工注册</a>
        </div>
        <p>当前系统时间：<%= new java.util.Date() %></p>

        <!-- 核心新增2：嵌入密码修改模块（完整复用，不修改原有结构） -->
        <div class="pwd-modify-module" style="margin-top: 30px;">
            <h4 class="pwd-modify-title">修改登录密码</h4>
            <!-- 密码修改提示消息 -->
            <div id="pwdMsg" class="pwd-msg">
                <c:if test="${not empty pwdMsg}">
                    <c:choose>
                        <c:when test="${pwdType == 'success'}">
                            <span class="success-msg">${pwdMsg}</span>
                        </c:when>
                        <c:otherwise>
                            <span class="error-msg">${pwdMsg}</span>
                        </c:otherwise>
                    </c:choose>
                </c:if>
            </div>
            <!-- 密码修改表单：指向统一修改接口，自动携带老板账号 -->
            <form id="pwdModifyForm" action="${pageContext.request.contextPath }/changePassword" method="post">
                <input type="hidden" name="empUsername" value="${loginEmp.empUsername}">
                
                <div class="pwd-form-item">
                    <label>原密码：</label>
                    <input type="password" id="oldPassword" name="oldPassword" class="pwd-input" required>
                </div>
                <p class="tip-text">请输入您当前的登录密码</p>

                <div class="pwd-form-item">
                    <label>新密码：</label>
                    <input type="password" id="newPassword" name="newPassword" class="pwd-input" required>
                </div>
                <p class="tip-text">新密码长度不少于6位</p>

                <div class="pwd-form-item">
                    <label>确认新密码：</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" class="pwd-input" required>
                </div>

                <button type="submit" class="pwd-submit-btn">提交修改</button>
            </form>
        </div>
    </div>

    <!-- 核心新增3：引入密码修改专属JS，复用前端校验逻辑 -->
    <script type="text/javascript" src="${pageContext.request.contextPath }/js/change-pwd.js"></script>
</body>
</html>