<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="service.EmployeeService" %>
<%@ page import="service.EmployeeServiceImpl" %>
<%@ page import="model.Employee" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>员工管理</title>
<link rel="stylesheet" href="${pageContext.request.contextPath }/css/style.css">
</head>
<body>
    <!-- 引入头部 -->
    <jsp:include page="header.jsp">
        <jsp:param name="pageFlag" value="allEmpPage" />
    </jsp:include>

    <div class="container">
        <h3>员工信息管理</h3>
        <% if (request.getAttribute("msg") != null) { %>
            <div class="msg"><%= request.getAttribute("msg") %></div>
        <% } %>

        <!-- 导入导出区域 -->
        <div class="import-export">
            <a href="${pageContext.request.contextPath }/exportEmp" class="btn btn-success">导出员工信息</a>
            <form action="${pageContext.request.contextPath }/importEmp" method="post" enctype="multipart/form-data" style="display: inline-block; margin-left: 20px;">
                <input type="file" name="excelFile" accept=".xlsx" required>
                <button type="submit" class="btn btn-primary">导入员工信息</button>
            </form>
        </div>

        <!-- 员工状态修改表单 -->
        <form action="${pageContext.request.contextPath }/updateEmpStatus" method="post" style="margin: 20px 0;">
            <div class="form-item">
                <label>员工工号：</label>
                <input type="text" name="empNo" required>
            </div>
            <div class="form-item">
                <label>状态：</label>
                <select name="status" required>
                    <option value="1">在职</option>
                    <option value="0">离职（禁用账号）</option>
                </select>
            </div>
            <div class="form-item form-submit">
                <button type="submit" class="btn btn-danger">修改状态</button>
            </div>
        </form>

        <!-- 员工列表 -->
        <table class="table">
            <tr>
                <th>工号</th>
                <th>姓名</th>
                <th>性别</th>
                <th>年龄</th>
                <th>部门</th>
                <th>职务</th>
                <th>在职状态</th>
                <th>入职日期</th>
                <th>账号</th>
            </tr>
            <%
                EmployeeService empService = new EmployeeServiceImpl();
                List<Employee> empList = empService.findAllEmp();
                for (Employee emp : empList) {
            %>
            <tr>
                <td><%= emp.getEmpNo() %></td>
                <td><%= emp.getEmpName() %></td>
                <td><%= emp.getEmpGender() %></td>
                <td><%= emp.getEmpAge() %></td>
                <td><%= emp.getEmpDepartment() %></td>
                <td><%= emp.getEmpPosition() %></td>
                <td><%= emp.getEmpStatus() == 1 ? "在职" : "离职" %></td>
                <td><%= emp.getEntryDate() %></td>
                <td><%= emp.getEmpUsername() %></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>