<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>部门经理首页</title>
<!-- 引入外部CSS，无内嵌样式 -->
<link rel="stylesheet" href="${pageContext.request.contextPath }/css/style.css">
<link rel="stylesheet" href="${pageContext.request.contextPath }/css/manager-index.css">
</head>
<body>
    <!-- 引入公共头部 -->
    <jsp:include page="header.jsp">
    <jsp:param name="pageFlag" value="personalInfoPage" />
</jsp:include>

    <!-- 隐藏域存储部门信息（供JS使用，动态适配） -->
    <input type="hidden" id="deptName" value="${loginEmp.empDepartment}">
    <input type="hidden" id="positionName" value="${loginEmp.empPosition}">

    <!-- 经理首页容器（动态渲染部门信息） -->
    <div class="manager-container">
        <!-- 头部标题（通过EL表达式动态渲染，适配所有部门） -->
        <div class="manager-header">
            <h2 class="manager-title">${loginEmp.empDepartment} - 经理工作台</h2>
            <h4 class="manager-subtitle">欢迎您，${loginEmp.empName}（${loginEmp.empPosition}）</h4>
        </div>

        <!-- 功能模块网格（移除“个人设置”卡片，保留其他三个核心功能） -->
        <div class="manager-function-grid">
            <div class="function-card">
                <div class="card-icon"></div>
                <h3 class="card-title">员工管理</h3>
                <p class="card-desc">管理本部门员工信息、入职离职、状态修改</p>
            </div>
            <div class="function-card">
                <div class="card-icon"></div>
                <h3 class="card-title">部门报表</h3>
                <p class="card-desc">查看本部门业绩、人员、考勤等数据报表</p>
            </div>
            <div class="function-card">
                <div class="card-icon"></div>
                <h3 class="card-title">权限配置</h3>
                <p class="card-desc">配置本部门员工功能权限、数据访问权限</p>
            </div>
        </div>

        <!-- 快速操作按钮（若有个人设置相关按钮，可一并移除；此处保持原有非个人设置按钮不变） -->
        <div class="manager-operation">
            <button class="opt-btn btn-primary" onclick="window.location.href='${pageContext.request.contextPath }/jsp/emp_manage.jsp'">
                进入员工管理
            </button>
            <button class="opt-btn btn-default" onclick="window.location.href='${pageContext.request.contextPath }/jsp/emp_index.jsp'">
                个人信息中心
            </button>
            <!-- 若原有“个人设置”快速按钮，可在此处删除 -->
        </div>
    </div>

    <!-- 引入外部JS，无内嵌业务逻辑 -->
    <script type="text/javascript" src="${pageContext.request.contextPath }/js/manager-index.js"></script>
</body>
</html>