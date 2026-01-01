<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>人事部门</title>
<link rel="stylesheet" href="${pageContext.request.contextPath }/css/style.css">
</head>
<body>
    <jsp:include page="header.jsp">
        <jsp:param name="pageFlag" value="hrPage" />
    </jsp:include>

    <div class="container">
        <h3>人事部门工作平台</h3>
        <div style="margin-top: 20px; line-height: 2;">
            <p>欢迎您，${loginEmp.empName }（人事部门-${loginEmp.empPosition }）</p>
            <p>当前权限：仅可访问人事部门相关工作内容</p>
            <p>人事部门核心工作：员工招聘、入职办理、账号注册、离职处理、员工档案管理等</p>
        </div>
    </div>
</body>
</html>