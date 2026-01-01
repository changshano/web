<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>员工注册</title>
<!-- 引入外部CSS文件（无内嵌样式） -->
<link rel="stylesheet" href="${pageContext.request.contextPath }/css/style.css">
<link rel="stylesheet" href="${pageContext.request.contextPath }/css/register.css">
<!-- 提前定义全局变量，供外部JS使用（传递最新工号） -->
<script type="text/javascript">
    // 仅用于传递后台数据，无业务逻辑，符合“JS不内嵌业务代码”要求
    window.latestEmpNo = "<%= new dao.EmployeeDaoImpl().getMaxEmpNo() %>";
</script>
</head>
<body>
    <jsp:include page="header.jsp">
        <jsp:param name="pageFlag" value="registerPage" />
    </jsp:include>

    <div class="container">
        <h3>员工账号注册</h3>
        <% if (request.getAttribute("msg") != null) { %>
            <div class="msg"><%= request.getAttribute("msg") %></div>
        <% } %>
        <form action="${pageContext.request.contextPath }/register" method="post">
            <!-- 工号：只读显示，不可修改 -->
            <div class="form-item">
                <label>6位工号：</label>
                <input type="text" id="empNo" name="empNo" class="input" readonly required>
            </div>
            <div class="form-item">
                <label>员工姓名：</label>
                <input type="text" name="empName" class="input" required>
            </div>
            <div class="form-item">
                <label>性别：</label>
                <select name="empGender" class="input" required>
                    <option value="男">男</option>
                    <option value="女">女</option>
                </select>
            </div>
            <div class="form-item">
                <label>年龄：</label>
                <input type="number" name="empAge" class="input" min="18" max="60" required>
            </div>
            <div class="form-item">
                <label>所属部门：</label>
                <select name="empDept" class="input" required>
                    <option value="销售部门">销售部门</option>
                    <option value="仓库管理">仓库管理</option>
                    <option value="采购部门">采购部门</option>
                    <option value="研发部门">研发部门</option>
                    <option value="财务部门">财务部门</option>
                    <option value="人事部门">人事部门</option>
                </select>
            </div>
            <div class="form-item">
                <label>职务：</label>
                <select name="empPosition" class="input" required>
                    <option value="普通员工">普通员工</option>
                    <option value="部门经理">部门经理</option>
                </select>
            </div>
            <div class="form-item">
                <label>入职日期：</label>
                <input type="date" name="entryDate" class="input" required>
            </div>
            <!-- 账号：只读显示，与工号一致 -->
            <div class="form-item">
                <label>登录账号：</label>
                <input type="text" id="empUsername" name="empUsername" class="input" readonly required>
            </div>
            <!-- 初始密码：明文显示（type="text"），不遮蔽 -->
            <div class="form-item">
                <label>初始密码：</label>
                <input type="text" name="empPassword" class="input" value="123456" readonly required>
            </div>
            <div class="form-item">
                <button type="submit" class="btn btn-primary">提交注册</button>
            </div>
        </form>
    </div>

    <!-- 引入外部JS文件（无内嵌业务脚本） -->
    <script type="text/javascript" src="${pageContext.request.contextPath }/js/register.js"></script>
</body>
</html>