<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="service.ProfitService" %>
<%@ page import="service.ProfitServiceImpl" %>
<%@ page import="model.Profit" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>赢利数据</title>
<link rel="stylesheet" href="${pageContext.request.contextPath }/css/style.css">
</head>
<body>
    <!-- 引入头部 -->
    <jsp:include page="header.jsp">
        <jsp:param name="pageFlag" value="profitPage" />
    </jsp:include>

    <div class="container">
        <h3>企业赢利数据</h3>

        <!-- 每日赢利 -->
        <h4>每日赢利</h4>
        <table class="table">
            <tr>
                <th>日期</th>
                <th>赢利金额（元）</th>
            </tr>
            <%
                ProfitService profitService = new ProfitServiceImpl();
                List<Profit> dayProfit = profitService.findProfitByType("日");
                for (Profit p : dayProfit) {
            %>
            <tr>
                <td><%= p.getProfitDate() %></td>
                <td><%= p.getProfitAmount() %></td>
            </tr>
            <% } %>
        </table>

        <!-- 每月赢利 -->
        <h4>每月赢利</h4>
        <table class="table">
            <tr>
                <th>月份</th>
                <th>赢利金额（元）</th>
            </tr>
            <%
                List<Profit> monthProfit = profitService.findProfitByType("月");
                for (Profit p : monthProfit) {
            %>
            <tr>
                <td><%= p.getProfitDate() %></td>
                <td><%= p.getProfitAmount() %></td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>