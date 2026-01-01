<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>老板首页 - 管理系统</title>
    <!-- 引入字体图标库（可选） -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <!-- 引入老板首页专用样式 -->
    <link rel="stylesheet" href="${pageContext.request.contextPath }/css/boss.css">
</head>
<body class="boss-body">
    <!-- 引入头部 -->
    <jsp:include page="header.jsp">
        <jsp:param name="pageFlag" value="personalInfoPage" />
    </jsp:include>

    <div class="boss-container">
        <!-- 顶部横幅 -->
        <div class="boss-header">
            <h1><i class="fas fa-crown"></i> 欢迎您，${loginEmp.empName } </h1>
            <p>喜茶企业管理系统 - 最高权限管理员</p>
        </div>

        <!-- 功能仪表板 -->
        <div class="boss-dashboard">
            <!-- 员工管理卡片 -->
            <div class="function-card primary">
                <h3 class="card-title"><i class="fas fa-users"></i> 员工管理</h3>
                <p class="card-content">管理所有员工信息，包括查看、编辑、删除员工记录，分配部门与权限。</p>
                <a href="${pageContext.request.contextPath }/jsp/emp_manage.jsp" class="btn">
                    <i class="fas fa-arrow-right"></i> 进入管理
                </a>
            </div>

            <!-- 赢利数据卡片 -->
            <div class="function-card success">
                <h3 class="card-title"><i class="fas fa-chart-line"></i> 赢利数据</h3>
                <p class="card-content">查看企业赢利报表，分析经营数据，生成可视化图表辅助决策。</p>
                <a href="${pageContext.request.contextPath }/jsp/profit.jsp" class="btn">
                    <i class="fas fa-arrow-right"></i> 查看数据
                </a>
            </div>

            <!-- 员工注册卡片 -->
            <div class="function-card danger">
                <h3 class="card-title"><i class="fas fa-user-plus"></i> 员工注册</h3>
                <p class="card-content">为新员工创建账户，分配初始权限，设置登录凭据。</p>
                <a href="${pageContext.request.contextPath }/jsp/register.jsp" class="btn">
                    <i class="fas fa-arrow-right"></i> 注册新员工
                </a>
            </div>
        </div>

        <!-- 系统信息面板 -->
        <div class="system-info">
            <h3><i class="fas fa-info-circle"></i> 系统信息</h3>
            <div class="info-item">
                <i class="fas fa-clock"></i>
                <span class="info-label">当前系统时间：</span>
                <span class="info-value"><%= new java.util.Date() %></span>
            </div>
            <div class="info-item">
                <i class="fas fa-user-tag"></i>
                <span class="info-label">用户角色：</span>
                <span class="info-value">超级管理员 (老板)</span>
            </div>
            <div class="info-item">
                <i class="fas fa-id-card"></i>
                <span class="info-label">登录账号：</span>
                <span class="info-value">${loginEmp.empUsername}</span>
            </div>
        </div>

        <!-- 密码修改模块 -->
        <div class="pwd-modify-module">
            <h3 class="pwd-modify-title"><i class="fas fa-key"></i> 修改登录密码</h3>
            
            <!-- 密码修改提示消息 -->
            <div id="pwdMsg" class="pwd-msg">
                <c:if test="${not empty pwdMsg}">
                    <c:choose>
                        <c:when test="${pwdType == 'success'}">
                            <span class="success-msg"><i class="fas fa-check-circle"></i> ${pwdMsg}</span>
                        </c:when>
                        <c:otherwise>
                            <span class="error-msg"><i class="fas fa-exclamation-circle"></i> ${pwdMsg}</span>
                        </c:otherwise>
                    </c:choose>
                </c:if>
            </div>
            
            <!-- 密码修改表单 -->
            <form id="pwdModifyForm" action="${pageContext.request.contextPath }/changePassword" method="post">
                <input type="hidden" name="empUsername" value="${loginEmp.empUsername}">
                
                <div class="pwd-form-item">
                    <label for="oldPassword"><i class="fas fa-lock"></i> 原密码：</label>
                    <input type="password" id="oldPassword" name="oldPassword" class="pwd-input" 
                           placeholder="请输入当前登录密码" required>
                </div>
                <p class="tip-text">请输入您当前的登录密码</p>

                <div class="pwd-form-item">
                    <label for="newPassword"><i class="fas fa-key"></i> 新密码：</label>
                    <input type="password" id="newPassword" name="newPassword" class="pwd-input" 
                           placeholder="请输入新密码（不少于6位）" required>
                </div>
                <p class="tip-text">新密码长度不少于6位，建议包含字母、数字和特殊字符</p>

                <div class="pwd-form-item">
                    <label for="confirmPassword"><i class="fas fa-check-double"></i> 确认新密码：</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" class="pwd-input" 
                           placeholder="请再次输入新密码" required>
                </div>
                <p class="tip-text">请确保两次输入的新密码一致</p>

                <button type="submit" class="pwd-submit-btn">
                    <i class="fas fa-save"></i> 提交修改
                </button>
            </form>
        </div>
    </div>

    <!-- 引入密码修改专属JS -->
    <script type="text/javascript" src="${pageContext.request.contextPath }/js/change-pwd.js"></script>
    
    <!-- 引入老板首页专用JS（如果需要） -->
    <script>
        // 页面加载动画
        document.addEventListener('DOMContentLoaded', function() {
            // 添加卡片悬停效果
            const cards = document.querySelectorAll('.function-card');
            cards.forEach(card => {
                card.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-5px)';
                });
                
                card.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0)';
                });
            });
            
            // 自动隐藏成功消息
            const successMsg = document.querySelector('.success-msg');
            if (successMsg) {
                setTimeout(() => {
                    successMsg.style.opacity = '0';
                    setTimeout(() => {
                        successMsg.parentElement.style.display = 'none';
                    }, 300);
                }, 3000);
            }
        });
    </script>
</body>
</html>