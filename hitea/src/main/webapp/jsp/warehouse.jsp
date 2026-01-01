<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>仓库管理</title>
<link rel="stylesheet" href="${pageContext.request.contextPath }/css/style.css">
</head>
<body>
    <jsp:include page="header.jsp">
        <jsp:param name="pageFlag" value="warehousePage" />
    </jsp:include>
    <div class="container">
        <h3>仓库管理工作平台</h3>
        <div style="margin-top: 20px; line-height: 2;">
            <p>欢迎您，${loginEmp.empName }（仓库管理-${loginEmp.empPosition }）</p>
            <p>当前权限：仅可访问仓库管理相关工作内容</p>
            <p>仓库管理核心工作：库存盘点、出入库登记、物料管理、库位优化等</p>
        </div>
    </div>
</body>
</html>