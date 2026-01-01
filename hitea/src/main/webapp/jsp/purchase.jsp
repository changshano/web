<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>采购部门工作平台</title>
    <!-- 引入字体图标库 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <!-- 引入采购部门专用样式 -->
    <link rel="stylesheet" href="${pageContext.request.contextPath }/css/purchase.css">
</head>
<body class="purchase-body">
    <!-- 引入头部 -->
    <jsp:include page="header.jsp">
        <jsp:param name="pageFlag" value="purchasePage" />
    </jsp:include>

    <div class="purchase-container">
        <!-- 顶部横幅 -->
        <div class="purchase-header">
            <h3><i class="fas fa-shopping-cart"></i> 喜茶采购部门工作平台</h3>
        </div>

        <!-- 欢迎信息卡片 -->
        <div class="welcome-card">
            <h4><i class="fas fa-user-tie"></i> 采购团队欢迎您</h4>
            
            <div class="user-info">
                <div class="user-avatar">
                    <span>${loginEmp.empName.charAt(0)}</span>
                </div>
                <div class="user-details">
                    <h5>${loginEmp.empName}</h5>
                    <p><i class="fas fa-shopping-bag"></i> 采购部门 - ${loginEmp.empPosition}</p>
                    <p><i class="fas fa-calendar-alt"></i> 登录时间：<%= new java.util.Date() %></p>
                </div>
            </div>

            <!-- 采购工作内容展示 -->
            <div class="purchase-works">
                <div class="work-item">
                    <i class="fas fa-search-dollar"></i>
                    <h5>供应商开发</h5>
                    <p>寻找优质供应商，评估供应商资质，建立供应商档案，维护供应商关系</p>
                </div>
                
                <div class="work-item">
                    <i class="fas fa-file-contract"></i>
                    <h5>采购订单管理</h5>
                    <p>创建采购订单，跟进订单进度，处理订单变更，管理订单档案</p>
                </div>
                
                <div class="work-item">
                    <i class="fas fa-box-open"></i>
                    <h5>原料采购</h5>
                    <p>根据需求计划采购原料，评估原料质量，确保原料及时供应</p>
                </div>
                
                <div class="work-item">
                    <i class="fas fa-chart-line"></i>
                    <h5>成本控制</h5>
                    <p>分析采购成本，制定成本控制策略，优化采购流程，降低采购费用</p>
                </div>
            </div>
        </div>

        <!-- 权限说明 -->
        <div class="permission-notice">
            <h5><i class="fas fa-shield-alt"></i> 当前权限说明</h5>
            <p>您目前拥有采购部门相关权限，可以访问以下内容：</p>
            <p>• 供应商信息管理</p>
            <p>• 采购订单处理</p>
            <p>• 原料采购计划</p>
            <p>• 采购数据分析</p>
        </div>

        <!-- 模拟统计数据 -->
        <div class="purchase-stats">
            <div class="stat-card primary">
                <i class="fas fa-handshake"></i>
                <h6>合作供应商</h6>
                <div class="stat-value">48</div>
            </div>
            
            <div class="stat-card success">
                <i class="fas fa-clipboard-check"></i>
                <h6>本月订单</h6>
                <div class="stat-value">156</div>
            </div>
            
            <div class="stat-card warning">
                <i class="fas fa-dollar-sign"></i>
                <h6>采购金额</h6>
                <div class="stat-value">¥ 85.6万</div>
            </div>
            
            <div class="stat-card info">
                <i class="fas fa-percentage"></i>
                <h6>成本节约</h6>
                <div class="stat-value">12.5%</div>
            </div>
            
            <div class="stat-card danger">
                <i class="fas fa-clock"></i>
                <h6>待处理订单</h6>
                <div class="stat-value">8</div>
            </div>
        </div>

        <!-- 成本分析图表 -->
        <div class="cost-analysis">
            <span class="cost-label">本月采购成本构成：</span>
            <div class="cost-chart">
                <div class="chart-segment" title="原料成本 40%"></div>
                <div class="chart-segment" title="物流成本 30%"></div>
                <div class="chart-segment" title="管理成本 20%"></div>
                <div class="chart-segment" title="其他成本 10%"></div>
                <div class="chart-legend">
                    <span>原料</span>
                    <span>物流</span>
                    <span>管理</span>
                    <span>其他</span>
                </div>
            </div>
        </div>

        <!-- 采购流程展示 -->
        <div class="procurement-process">
            <h5><i class="fas fa-project-diagram"></i> 标准采购流程</h5>
            <div class="process-steps">
                <div class="process-step active">
                    <div class="step-icon">
                        <i class="fas fa-clipboard-list"></i>
                    </div>
                    <span class="step-label">需求分析</span>
                </div>
                
                <div class="process-step active">
                    <div class="step-icon">
                        <i class="fas fa-search"></i>
                    </div>
                    <span class="step-label">供应商选择</span>
                </div>
                
                <div class="process-step">
                    <div class="step-icon">
                        <i class="fas fa-file-contract"></i>
                    </div>
                    <span class="step-label">订单确认</span>
                </div>
                
                <div class="process-step">
                    <div class="step-icon">
                        <i class="fas fa-truck-loading"></i>
                    </div>
                    <span class="step-label">货物交付</span>
                </div>
                
                <div class="process-step">
                    <div class="step-icon">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <span class="step-label">验收结算</span>
                </div>
            </div>
        </div>

        <!-- 供应商概览 -->
        <div class="suppliers-overview">
            <h5><i class="fas fa-users"></i> 主要供应商概览</h5>
            <div class="suppliers-list">
                <div class="supplier-item">
                    <div class="supplier-logo">JD</div>
                    <div class="supplier-info">
                        <h6>京东原料</h6>
                        <p><i class="fas fa-map-marker-alt"></i> 北京市</p>
                        <p><i class="fas fa-phone"></i> 010-12345678</p>
                        <div class="supplier-rating">
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star-half-alt"></i>
                        </div>
                    </div>
                </div>
                
                <div class="supplier-item success">
                    <div class="supplier-logo">AL</div>
                    <div class="supplier-info">
                        <h6>阿里农场</h6>
                        <p><i class="fas fa-map-marker-alt"></i> 杭州市</p>
                        <p><i class="fas fa-phone"></i> 0571-87654321</p>
                        <div class="supplier-rating">
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                        </div>
                    </div>
                </div>
                
                <div class="supplier-item warning">
                    <div class="supplier-logo">SF</div>
                    <div class="supplier-info">
                        <h6>顺丰供应链</h6>
                        <p><i class="fas fa-map-marker-alt"></i> 深圳市</p>
                        <p><i class="fas fa-phone"></i> 0755-12345678</p>
                        <div class="supplier-rating">
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                        </div>
                    </div>
                </div>
                
                <div class="supplier-item danger">
                    <div class="supplier-logo">TX</div>
                    <div class="supplier-info">
                        <h6>腾讯企点</h6>
                        <p><i class="fas fa-map-marker-alt"></i> 深圳市</p>
                        <p><i class="fas fa-phone"></i> 0755-87654321</p>
                        <div class="supplier-rating">
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="far fa-star"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- 采购装饰元素 -->
    <div class="purchase-decor">
        <i class="fas fa-shopping-cart"></i>
        <i class="fas fa-box"></i>
        <i class="fas fa-truck"></i>
    </div>
    
    <!-- 购物车动画图标 -->
    <div class="cart-icon">
        <i class="fas fa-shopping-cart"></i>
    </div>

    <!-- 采购页面专用脚本 -->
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
            
            // 供应商项点击效果
            const supplierItems = document.querySelectorAll('.supplier-item');
            supplierItems.forEach(item => {
                item.addEventListener('click', function() {
                    this.classList.toggle('selected');
                    this.style.transform = this.classList.contains('selected') ? 'translateX(10px)' : 'translateX(0)';
                });
            });
            
            // 模拟流程步骤切换
            const processSteps = document.querySelectorAll('.process-step');
            let currentStep = 0;
            
            function updateProcessSteps() {
                processSteps.forEach((step, index) => {
                    if (index <= currentStep) {
                        step.classList.add('active');
                    } else {
                        step.classList.remove('active');
                    }
                });
                
                currentStep = (currentStep + 1) % processSteps.length;
            }
            
            // 每3秒自动切换一个步骤
            setInterval(updateProcessSteps, 3000);
            
            // 模拟实时数据更新
            setInterval(() => {
                const pendingOrders = document.querySelector('.purchase-stats .stat-card.danger .stat-value');
                if (pendingOrders) {
                    const currentValue = parseInt(pendingOrders.textContent);
                    const newValue = Math.max(0, currentValue + Math.floor(Math.random() * 3) - 1);
                    pendingOrders.textContent = newValue;
                }
            }, 8000); // 每8秒更新一次
        });
    </script>
</body>
</html>