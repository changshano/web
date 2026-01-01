<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>财务部门</title>
<link rel="stylesheet" href="${pageContext.request.contextPath }/css/style.css">
</head>
<body>
    <jsp:include page="header.jsp">
        <jsp:param name="pageFlag" value="financePage" />
    </jsp:include>
    <div class="container">
        <h3>财务部门工作平台</h3>
        <div style="margin-top: 20px; line-height: 2;">
            <p>欢迎您，${loginEmp.empName }（财务部门-${loginEmp.empPosition }）</p>
            <p>当前权限：仅可访问财务部门相关工作内容</p>
            <p>财务部门核心工作：分析公司资金变化等</p>
        </div>
    </div>
</body>
</html>