<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>财务部门工作平台</title>
    <!-- 引入字体图标库 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <!-- 引入财务部门专用样式 -->
    <link rel="stylesheet" href="${pageContext.request.contextPath }/css/finance.css">
</head>
<body class="finance-body">
    <!-- 引入头部 -->
    <jsp:include page="header.jsp">
        <jsp:param name="pageFlag" value="financePage" />
    </jsp:include>

    <div class="finance-container">
        <!-- 顶部横幅 -->
        <div class="finance-header">
            <h3><i class="fas fa-chart-pie"></i> 喜茶财务部门工作平台</h3>
        </div>

        <!-- 欢迎信息卡片 -->
        <div class="welcome-card">
            <h4><i class="fas fa-user-tie"></i> 财务团队欢迎您</h4>
            
            <div class="user-info">
                <div class="user-avatar">
                    <span>${loginEmp.empName.charAt(0)}</span>
                </div>
                <div class="user-details">
                    <h5>${loginEmp.empName}</h5>
                    <p><i class="fas fa-coins"></i> 财务部门 - ${loginEmp.empPosition}</p>
                    <p><i class="fas fa-calendar-alt"></i> 登录时间：<%= new java.util.Date() %></p>
                </div>
            </div>

            <!-- 财务工作内容展示 -->
            <div class="finance-works">
                <div class="work-item">
                    <i class="fas fa-chart-line"></i>
                    <h5>资金分析</h5>
                    <p>分析公司资金流入流出情况，监控现金流变化，预测资金需求，优化资金配置</p>
                </div>
                
                <div class="work-item">
                    <i class="fas fa-file-invoice-dollar"></i>
                    <h5>财务报表</h5>
                    <p>编制资产负债表、利润表、现金流量表，进行财务数据分析，提供决策支持</p>
                </div>
                
                <div class="work-item">
                    <i class="fas fa-calculator"></i>
                    <h5>成本核算</h5>
                    <p>核算产品成本、运营成本，分析成本结构，制定成本控制措施，提高盈利能力</p>
                </div>
                
                <div class="work-item">
                    <i class="fas fa-balance-scale"></i>
                    <h5>预算管理</h5>
                    <p>编制年度预算，监控预算执行情况，进行预算差异分析，调整预算计划</p>
                </div>
            </div>
        </div>

        <!-- 权限说明 -->
        <div class="permission-notice">
            <h5><i class="fas fa-shield-alt"></i> 当前权限说明</h5>
            <p>您目前拥有财务部门相关权限，可以访问以下内容：</p>
            <p>• 财务报表查看与分析</p>
            <p>• 资金流水管理</p>
            <p>• 成本核算系统</p>
            <p>• 预算编制与监控</p>
        </div>

        <!-- 模拟统计数据 -->
        <div class="finance-stats">
            <div class="stat-card primary">
                <i class="fas fa-money-bill-wave"></i>
                <h6>现金余额</h6>
                <div class="stat-value">¥ 1,256万</div>
            </div>
            
            <div class="stat-card success">
                <i class="fas fa-arrow-up"></i>
                <h6>本月收入</h6>
                <div class="stat-value">¥ 856万</div>
            </div>
            
            <div class="stat-card warning">
                <i class="fas fa-arrow-down"></i>
                <h6>本月支出</h6>
                <div class="stat-value">¥ 624万</div>
            </div>
            
            <div class="stat-card info">
                <i class="fas fa-percentage"></i>
                <h6>利润率</h6>
                <div class="stat-value">18.5%</div>
            </div>
            
            <div class="stat-card danger">
                <i class="fas fa-exclamation-triangle"></i>
                <h6>逾期账款</h6>
                <div class="stat-value">¥ 85万</div>
            </div>
            
            <div class="stat-card secondary">
                <i class="fas fa-hand-holding-usd"></i>
                <h6>预算执行率</h6>
                <div class="stat-value">92%</div>
            </div>
        </div>

        <!-- 资金流向图表 -->
        <div class="cash-flow">
            <h5><i class="fas fa-exchange-alt"></i> 本月资金流向分布</h5>
            <div class="flow-chart">
                <span class="flow-label">资金分配：</span>
                <div class="flow-visual">
                    <div class="flow-segment" title="运营费用 40%"></div>
                    <div class="flow-segment" title="研发投入 30%"></div>
                    <div class="flow-segment" title="市场推广 20%"></div>
                    <div class="flow-segment" title="其他支出 10%"></div>
                    <div class="flow-legend">
                        <span>运营</span>
                        <span>研发</span>
                        <span>市场</span>
                        <span>其他</span>
                    </div>
                </div>
            </div>
        </div>

        <!-- 财务报表展示 -->
        <div class="financial-reports">
            <h5><i class="fas fa-file-alt"></i> 最新财务报表</h5>
            <div class="reports-grid">
                <div class="report-item income">
                    <div class="report-header">
                        <h6 class="report-title">利润表</h6>
                        <span class="report-period">本月</span>
                    </div>
                    <p class="report-content">公司本月营业收入与成本费用对比分析</p>
                    <div class="report-numbers">
                        <div>
                            <span style="font-size: 12px; color: #666;">净利润：</span>
                            <span class="report-value positive-value">¥ 232万</span>
                        </div>
                        <span class="report-change change-up">+12.5%</span>
                    </div>
                </div>
                
                <div class="report-item expense">
                    <div class="report-header">
                        <h6 class="report-title">现金流量表</h6>
                        <span class="report-period">Q3</span>
                    </div>
                    <p class="report-content">第三季度公司现金流入流出详细记录</p>
                    <div class="report-numbers">
                        <div>
                            <span style="font-size: 12px; color: #666;">净现金流：</span>
                            <span class="report-value positive-value">¥ 185万</span>
                        </div>
                        <span class="report-change change-up">+8.3%</span>
                    </div>
                </div>
                
                <div class="report-item profit">
                    <div class="report-header">
                        <h6 class="report-title">资产负债表</h6>
                        <span class="report-period">年度</span>
                    </div>
                    <p class="report-content">公司资产、负债和所有者权益状况</p>
                    <div class="report-numbers">
                        <div>
                            <span style="font-size: 12px; color: #666;">总资产：</span>
                            <span class="report-value positive-value">¥ 5,680万</span>
                        </div>
                        <span class="report-change change-up">+15.2%</span>
                    </div>
                </div>
            </div>
        </div>

        <!-- 财务分析指标 -->
        <div class="financial-metrics">
            <h5><i class="fas fa-chart-bar"></i> 关键财务指标</h5>
            <div class="metrics-grid">
                <div class="metric-item good">
                    <div class="metric-icon">
                        <i class="fas fa-bolt"></i>
                    </div>
                    <div class="metric-info">
                        <h6>流动比率</h6>
                        <p>流动资产 / 流动负债</p>
                    </div>
                    <span class="metric-value">2.4</span>
                </div>
                
                <div class="metric-item good">
                    <div class="metric-icon">
                        <i class="fas fa-tachometer-alt"></i>
                    </div>
                    <div class="metric-info">
                        <h6>应收账款周转率</h6>
                        <p>收入 / 平均应收账款</p>
                    </div>
                    <span class="metric-value">8.6</span>
                </div>
                
                <div class="metric-item warning">
                    <div class="metric-icon">
                        <i class="fas fa-weight-hanging"></i>
                    </div>
                    <div class="metric-info">
                        <h6>负债率</h6>
                        <p>总负债 / 总资产</p>
                    </div>
                    <span class="metric-value">42%</span>
                </div>
                
                <div class="metric-item good">
                    <div class="metric-icon">
                        <i class="fas fa-coins"></i>
                    </div>
                    <div class="metric-info">
                        <h6>ROE</h6>
                        <p>净资产收益率</p>
                    </div>
                    <span class="metric-value">15.8%</span>
                </div>
            </div>
        </div>
    </div>

    <!-- 财务装饰元素 -->
    <div class="finance-decor">
        <i class="fas fa-chart-line"></i>
        <i class="fas fa-coins"></i>
        <i class="fas fa-calculator"></i>
    </div>
    
    <!-- 钱币动画 -->
    <div class="coin-animation">
        <div class="coin">¥</div>
        <div class="coin">¥</div>
        <div class="coin">¥</div>
        <div class="coin">¥</div>
    </div>

    <!-- 财务页面专用脚本 -->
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
                    const target = parseFloat(originalText.replace(/[^0-9.]/g, '')) || 100;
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
                            stat.textContent = current.toFixed(1) + '%';
                        } else {
                            stat.textContent = current.toFixed(1);
                        }
                    }, 30);
                }, 500);
            });
            
            // 报表项点击效果
            const reportItems = document.querySelectorAll('.report-item');
            reportItems.forEach(item => {
                item.addEventListener('click', function() {
                    this.classList.toggle('selected');
                    this.style.transform = this.classList.contains('selected') ? 'scale(1.02)' : 'scale(1)';
                });
            });
            
            // 指标项悬停效果
            const metricItems = document.querySelectorAll('.metric-item');
            metricItems.forEach(item => {
                item.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateX(5px)';
                });
                
                item.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateX(0)';
                });
            });
            
            // 资金流向图表动画
            const flowSegments = document.querySelectorAll('.flow-segment');
            flowSegments.forEach(segment => {
                const currentWidth = segment.style.width;
                segment.style.width = '0';
                
                setTimeout(() => {
                    segment.style.width = currentWidth;
                }, 300);
            });
            
            // 模拟财务数据实时更新
            setInterval(() => {
                const cashBalance = document.querySelector('.finance-stats .stat-card.primary .stat-value');
                if (cashBalance) {
                    const currentValue = parseFloat(cashBalance.textContent.replace(/[^0-9.]/g, ''));
                    const newValue = Math.max(0, currentValue + (Math.random() * 10 - 5));
                    cashBalance.textContent = '¥ ' + Math.round(newValue) + '万';
                }
                
                // 随机更新一个指标
                const metrics = document.querySelectorAll('.metric-value');
                if (metrics.length > 0) {
                    const randomMetric = metrics[Math.floor(Math.random() * metrics.length)];
                    const currentValue = parseFloat(randomMetric.textContent);
                    const newValue = Math.max(0, currentValue + (Math.random() * 0.5 - 0.25));
                    
                    if (randomMetric.textContent.includes('%')) {
                        randomMetric.textContent = newValue.toFixed(1) + '%';
                    } else {
                        randomMetric.textContent = newValue.toFixed(1);
                    }
                }
            }, 15000); // 每15秒更新一次
        });
    </script>
</body>
</html>