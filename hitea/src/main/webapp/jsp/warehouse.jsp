<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>仓库管理工作平台</title>
    <!-- 引入字体图标库 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <!-- 引入仓库管理专用样式 -->
    <link rel="stylesheet" href="${pageContext.request.contextPath }/css/warehouse.css">
</head>
<body class="warehouse-body">
    <!-- 引入头部 -->
    <jsp:include page="header.jsp">
        <jsp:param name="pageFlag" value="warehousePage" />
    </jsp:include>

    <div class="warehouse-container">
        <!-- 顶部横幅 -->
        <div class="warehouse-header">
            <h3><i class="fas fa-warehouse"></i> 仓库管理工作平台</h3>
        </div>

        <!-- 欢迎信息卡片 -->
        <div class="welcome-card">
            <h4><i class="fas fa-user-hard-hat"></i> 仓库管理团队欢迎您</h4>
            
            <div class="user-info">
                <div class="user-avatar">
                    <span>${loginEmp.empName.charAt(0)}</span>
                </div>
                <div class="user-details">
                    <h5>${loginEmp.empName}</h5>
                    <p><i class="fas fa-hard-hat"></i> 仓库管理 - ${loginEmp.empPosition}</p>
                    <p><i class="fas fa-calendar-alt"></i> 登录时间：<%= new java.util.Date() %></p>
                </div>
            </div>

            <!-- 仓库工作内容展示 -->
            <div class="warehouse-works">
                <div class="work-item">
                    <i class="fas fa-clipboard-list"></i>
                    <h5>库存盘点</h5>
                    <p>定期进行库存盘点，确保账实相符，处理库存差异，更新库存记录</p>
                </div>
                
                <div class="work-item">
                    <i class="fas fa-exchange-alt"></i>
                    <h5>出入库登记</h5>
                    <p>管理货物出入库流程，登记入库单和出库单，跟踪货物移动记录</p>
                </div>
                
                <div class="work-item">
                    <i class="fas fa-boxes"></i>
                    <h5>物料管理</h5>
                    <p>分类管理各类物料，设置安全库存，监控物料有效期，优化物料存储</p>
                </div>
                
                <div class="work-item">
                    <i class="fas fa-arrows-alt"></i>
                    <h5>库位优化</h5>
                    <p>优化仓库布局，合理规划库位，提高空间利用率，优化拣货路径</p>
                </div>
            </div>
        </div>

        <!-- 权限说明 -->
        <div class="permission-notice">
            <h5><i class="fas fa-shield-alt"></i> 当前权限说明</h5>
            <p>您目前拥有仓库管理相关权限，可以访问以下内容：</p>
            <p>• 库存信息查询与修改</p>
            <p>• 出入库单管理</p>
            <p>• 仓库区域管理</p>
            <p>• 物料信息维护</p>
        </div>

        <!-- 模拟统计数据 -->
        <div class="warehouse-stats">
            <div class="stat-card primary">
                <i class="fas fa-box-open"></i>
                <h6>总库存品种</h6>
                <div class="stat-value">1,245</div>
            </div>
            
            <div class="stat-card success">
                <i class="fas fa-arrow-down"></i>
                <h6>今日入库</h6>
                <div class="stat-value">156</div>
            </div>
            
            <div class="stat-card warning">
                <i class="fas fa-arrow-up"></i>
                <h6>今日出库</h6>
                <div class="stat-value">89</div>
            </div>
            
            <div class="stat-card info">
                <i class="fas fa-chart-pie"></i>
                <h6>库存周转率</h6>
                <div class="stat-value">85%</div>
            </div>
            
            <div class="stat-card secondary">
                <i class="fas fa-exclamation-triangle"></i>
                <h6>低库存预警</h6>
                <div class="stat-value">12</div>
            </div>
        </div>

        <!-- 库存水平指示器 -->
        <div class="inventory-level">
            <span style="font-size: 14px; font-weight: 600; color: #2c3e50;">整体库存水平：</span>
            <div class="level-indicator">
                <div class="level-fill"></div>
                <div class="level-markers">
                    <span class="level-marker">0%</span>
                    <span class="level-marker">25%</span>
                    <span class="level-marker">50%</span>
                    <span class="level-marker">75%</span>
                    <span class="level-marker">100%</span>
                </div>
            </div>
            <span style="font-size: 16px; font-weight: 700; color: #3498db;">75%</span>
        </div>

        <!-- 仓库模拟布局 -->
        <div class="warehouse-layout">
            <h5><i class="fas fa-th-large"></i> 仓库平面布局概览</h5>
            <div class="layout-grid">
                <div class="grid-cell full" data-content="A区-电子产品" style="grid-column: span 2; grid-row: span 2;"></div>
                <div class="grid-cell half" data-content="B区-办公用品" style="grid-column: span 2;"></div>
                <div class="grid-cell full" data-content="C区-机械设备" style="grid-column: span 2; grid-row: span 2;"></div>
                <div class="grid-cell half" data-content="D区-包装材料"></div>
                <div class="grid-cell empty" data-content="E区-空闲"></div>
                <div class="grid-cell full" data-content="F区-化工原料" style="grid-column: span 2;"></div>
                <div class="grid-cell empty" data-content="G区-空闲"></div>
                <div class="grid-cell half" data-content="H区-工具设备"></div>
                <div class="grid-cell half" data-content="I区-备用物资"></div>
                <div class="grid-cell empty" data-content="J区-空闲"></div>
                <div class="grid-cell full" data-content="K区-成品仓库" style="grid-column: span 2; grid-row: span 2;"></div>
                <div class="grid-cell half" data-content="L区-临时存储"></div>
            </div>
        </div>
    </div>

    <!-- 仓库装饰元素 -->
    <div class="warehouse-decor">
        <i class="fas fa-pallet"></i>
        <i class="fas fa-box"></i>
        <i class="fas fa-warehouse"></i>
    </div>
    
    <!-- 叉车动画图标 -->
    <div class="forklift-icon">
        <i class="fas fa-truck-loading"></i>
    </div>

    <!-- 仓库页面专用脚本 -->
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
                        
                        if (originalText.includes('%')) {
                            stat.textContent = Math.round(current) + '%';
                        } else if (originalText.includes(',')) {
                            // 处理带逗号的数字
                            stat.textContent = Math.round(current).toLocaleString();
                        } else {
                            stat.textContent = Math.round(current);
                        }
                    }, 30);
                }, 500);
            });
            
            // 库存水平动画
            const levelFill = document.querySelector('.level-fill');
            if (levelFill) {
                setTimeout(() => {
                    levelFill.style.width = '75%';
                }, 300);
            }
            
            // 网格单元格点击效果
            const gridCells = document.querySelectorAll('.grid-cell');
            gridCells.forEach(cell => {
                cell.addEventListener('click', function() {
                    this.classList.toggle('selected');
                    this.style.transform = this.classList.contains('selected') ? 'scale(1.1)' : 'scale(1)';
                    this.style.boxShadow = this.classList.contains('selected') ? '0 6px 12px rgba(0, 0, 0, 0.2)' : '0 4px 8px rgba(0, 0, 0, 0.1)';
                });
            });
            
            // 模拟实时库存更新
            setInterval(() => {
                const todayIn = document.querySelector('.warehouse-stats .stat-card.success .stat-value');
                const todayOut = document.querySelector('.warehouse-stats .stat-card.warning .stat-value');
                
                if (todayIn && todayOut) {
                    const inValue = Math.max(0, parseInt(todayIn.textContent) + Math.floor(Math.random() * 3) - 1);
                    const outValue = Math.max(0, parseInt(todayOut.textContent) + Math.floor(Math.random() * 3) - 1);
                    
                    todayIn.textContent = inValue.toLocaleString();
                    todayOut.textContent = outValue.toLocaleString();
                }
            }, 10000); // 每10秒更新一次
        });
    </script>
</body>
</html>