<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>销售部门工作平台</title>
    <!-- 引入字体图标库 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <!-- 引入销售部门专用样式 -->
    <link rel="stylesheet" href="${pageContext.request.contextPath }/css/sales.css">
</head>
<body class="sales-body">
    <!-- 引入头部 -->
    <jsp:include page="header.jsp">
        <jsp:param name="pageFlag" value="salesPage" />
    </jsp:include>

    <div class="sales-container">
        <!-- 顶部横幅 -->
        <div class="sales-header">
            <h3><i class="fas fa-chart-line"></i> 喜茶销售部门工作平台</h3>
        </div>

        <!-- 欢迎信息卡片 -->
        <div class="welcome-card">
            <h4><i class="fas fa-user-tie"></i> 销售团队欢迎您</h4>
            
            <div class="user-info">
                <div class="user-avatar">
                    <span>${loginEmp.empName.charAt(0)}</span>
                </div>
                <div class="user-details">
                    <h5>${loginEmp.empName}</h5>
                    <p><i class="fas fa-briefcase"></i> 销售部门 - ${loginEmp.empPosition}</p>
                    <p><i class="fas fa-calendar-alt"></i> 登录时间：<%= new java.util.Date() %></p>
                </div>
            </div>

            <!-- 销售工作内容展示 -->
            <div class="sales-works">
                <div class="work-item">
                    <i class="fas fa-users"></i>
                    <h5>客户开发</h5>
                    <p>寻找新客户资源，建立客户关系，拓展市场渠道，制定客户开发计划</p>
                </div>
                
                <div class="work-item">
                    <i class="fas fa-clipboard-check"></i>
                    <h5>订单跟进</h5>
                    <p>处理客户订单，跟进订单进度，协调内外部资源，确保订单准时交付</p>
                </div>
                
                <div class="work-item">
                    <i class="fas fa-chart-bar"></i>
                    <h5>业绩统计</h5>
                    <p>统计销售数据，分析业绩趋势，生成销售报表，评估团队和个人绩效</p>
                </div>
                
                <div class="work-item">
                    <i class="fas fa-money-check-alt"></i>
                    <h5>回款管理</h5>
                    <p>跟进客户回款进度，处理账款问题，优化回款流程，降低坏账风险</p>
                </div>
            </div>
        </div>

        <!-- 权限说明 -->
        <div class="permission-notice">
            <h5><i class="fas fa-shield-alt"></i> 当前权限说明</h5>
            <p>您目前拥有销售部门相关权限，可以访问以下内容：</p>
            <p>• 客户信息管理</p>
            <p>• 销售订单处理</p>
            <p>• 业绩数据查看</p>
            <p>• 个人工作报表</p>
        </div>

        <!-- 模拟统计数据 -->
        <div class="sales-stats">
            <div class="stat-card primary">
                <i class="fas fa-user-plus"></i>
                <h6>本月新客户</h6>
                <div class="stat-value">24</div>
            </div>
            
            <div class="stat-card success">
                <i class="fas fa-handshake"></i>
                <h6>成交订单数</h6>
                <div class="stat-value">156</div>
            </div>
            
            <div class="stat-card warning">
                <i class="fas fa-dollar-sign"></i>
                <h6>本月销售额</h6>
                <div class="stat-value">¥ 128.5万</div>
            </div>
            
            <div class="stat-card info">
                <i class="fas fa-trophy"></i>
                <h6>业绩完成率</h6>
                <div class="stat-value">85%</div>
            </div>
        </div>
    </div>

    <!-- 背景装饰元素 -->
    <div class="sales-decor">
        <i class="fas fa-chart-line"></i>
        <i class="fas fa-users"></i>
        <i class="fas fa-handshake"></i>
        <i class="fas fa-trophy"></i>
    </div>

    <!-- 销售页面专用脚本（如果需要） -->
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // 卡片悬停效果
            const workItems = document.querySelectorAll('.work-item');
            workItems.forEach(item => {
                item.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-5px)';
                });
                
                item.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0)';
                });
            });
            
            // 统计数据动画
            const statValues = document.querySelectorAll('.stat-value');
            statValues.forEach(stat => {
                const originalText = stat.textContent;
                stat.textContent = '0';
                
                setTimeout(() => {
                    let current = 0;
                    const target = parseInt(originalText.replace(/[^0-9]/g, '')) || 100;
                    const increment = target / 50;
                    const timer = setInterval(() => {
                        current += increment;
                        if (current >= target) {
                            current = target;
                            clearInterval(timer);
                        }
                        
                        if (originalText.includes('¥')) {
                            stat.textContent = '¥ ' + Math.round(current) + (originalText.includes('万') ? '万' : '');
                        } else if (originalText.includes('%')) {
                            stat.textContent = Math.round(current) + '%';
                        } else {
                            stat.textContent = Math.round(current);
                        }
                    }, 30);
                }, 500);
            });
        });
    </script>
</body>
</html>