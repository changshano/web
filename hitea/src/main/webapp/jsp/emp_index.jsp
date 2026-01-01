<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>个人信息 - 普通员工</title>
<!-- 引入样式，确保路径正确 -->
<link rel="stylesheet" href="${pageContext.request.contextPath }/css/style.css">
<link rel="stylesheet" href="${pageContext.request.contextPath }/css/change-pwd.css">
</head>
<body>
    <!-- 引入公共头部：传递pageFlag=personalInfoPage，适配权限校验 -->
    <jsp:include page="header.jsp">
        <jsp:param name="pageFlag" value="personalInfoPage" />
    </jsp:include>

    <!-- 个人信息展示 -->
    <div class="container" style="width: 600px; margin: 30px auto;">
        <h3 style="text-align: center; color: #2c3e50; margin-bottom: 20px;">个人信息详情</h3>
        <div style="line-height: 2.5; font-size: 14px; padding: 20px; background: #f8f9fa; border-radius: 8px;">
            <p><strong>工号：</strong>${loginEmp.empNo}</p>
            <p><strong>姓名：</strong>${loginEmp.empName}</p>
            <p><strong>性别：</strong>${loginEmp.empGender}</p>
            <p><strong>年龄：</strong>${loginEmp.empAge}</p>
            <p><strong>所属部门：</strong>${loginEmp.empDepartment}</p>
            <p><strong>职务：</strong>${loginEmp.empPosition}</p>
            <p><strong>入职日期：</strong>${loginEmp.entryDate}</p>
            <p><strong>登录账号：</strong>${loginEmp.empUsername}</p>
            <p><strong>在职状态：</strong>${loginEmp.empStatus == 1 ? "在职" : "离职"}</p>
        </div>

        <!-- 密码修改模块（复用已有功能） -->
        <div class="pwd-modify-module">
            <h4 class="pwd-modify-title">修改登录密码</h4>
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

    <!-- 引入JS，确保路径正确 -->
    <script type="text/javascript" src="${pageContext.request.contextPath }/js/change-pwd.js"></script>
</body>
</html>