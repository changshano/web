<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>销售部门</title>
<link rel="stylesheet" href="${pageContext.request.contextPath }/css/style.css">
</head>
<body>
    <!-- 引入头部 -->
    <jsp:include page="header.jsp">
        <jsp:param name="pageFlag" value="salesPage" />
    </jsp:include>

    <div class="container">
        <h3>销售部门工作平台</h3>
        <div style="margin-top: 20px; line-height: 2;">
            <p>欢迎您，${loginEmp.empName }（销售部门-${loginEmp.empPosition }）</p>
            <p>当前权限：仅可访问销售部门相关工作内容</p>
            <p>销售部门核心工作：客户开发、订单跟进、业绩统计、回款管理等</p>
        </div>
    </div>
</body>
</html>