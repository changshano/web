<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="service.ProfitService" %>
<%@ page import="service.ProfitServiceImpl" %>
<%@ page import="model.Profit" %>
<%@ page import="java.util.List" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page import="java.text.NumberFormat" %>
<%
    ProfitService profitService = new ProfitServiceImpl();
    List<Profit> dayProfit = profitService.findProfitByType("日");
    List<Profit> monthProfit = profitService.findProfitByType("月");
    
    // 计算汇总数据
    BigDecimal totalDayProfit = BigDecimal.ZERO;
    BigDecimal totalMonthProfit = BigDecimal.ZERO;
    BigDecimal avgDayProfit = BigDecimal.ZERO;
    BigDecimal avgMonthProfit = BigDecimal.ZERO;
    
    if (dayProfit != null && !dayProfit.isEmpty()) {
        for (Profit p : dayProfit) {
            totalDayProfit = totalDayProfit.add(p.getProfitAmount());
        }
        avgDayProfit = totalDayProfit.divide(new BigDecimal(dayProfit.size()), 2, BigDecimal.ROUND_HALF_UP);
    }
    
    if (monthProfit != null && !monthProfit.isEmpty()) {
        for (Profit p : monthProfit) {
            totalMonthProfit = totalMonthProfit.add(p.getProfitAmount());
        }
        avgMonthProfit = totalMonthProfit.divide(new BigDecimal(monthProfit.size()), 2, BigDecimal.ROUND_HALF_UP);
    }
    
    // 数字格式化
    NumberFormat numberFormat = NumberFormat.getInstance();
    numberFormat.setGroupingUsed(true);
    numberFormat.setMaximumFractionDigits(2);
    numberFormat.setMinimumFractionDigits(2);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>企业赢利数据分析平台</title>
    <!-- 引入字体图标库 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <!-- 引入赢利数据专用样式 -->
    <link rel="stylesheet" href="${pageContext.request.contextPath }/css/profit.css">
    <!-- 引入Chart.js库 -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body class="profit-body">
    <!-- 引入头部 -->
    <jsp:include page="header.jsp">
        <jsp:param name="pageFlag" value="profitPage" />
    </jsp:include>

    <div class="profit-container">
        <!-- 顶部横幅 -->
        <div class="profit-header">
            <h3><i class="fas fa-chart-line"></i> 喜茶企业赢利数据分析平台</h3>
        </div>

        <!-- 赢利概览 -->
        <div class="profit-overview">
            <div class="overview-card primary">
                <i class="fas fa-calendar-day"></i>
                <h6>日均赢利</h6>
                <div class="overview-value">¥ <%= numberFormat.format(avgDayProfit) %></div>
            </div>
            
            <div class="overview-card success">
                <i class="fas fa-calendar-alt"></i>
                <h6>月均赢利</h6>
                <div class="overview-value">¥ <%= numberFormat.format(avgMonthProfit) %></div>
            </div>
            
            <div class="overview-card warning">
                <i class="fas fa-money-bill-wave"></i>
                <h6>累计赢利</h6>
                <div class="overview-value">¥ <%= numberFormat.format(totalDayProfit.add(totalMonthProfit)) %></div>
            </div>
            
            <div class="overview-card info">
                <i class="fas fa-chart-bar"></i>
                <h6>数据记录</h6>
                <div class="overview-value"><%= dayProfit.size() + monthProfit.size() %></div>
            </div>
        </div>

        <!-- 数据过滤器 -->
        <div class="data-filters">
            <div class="filter-item">
                <label for="timeRange"><i class="fas fa-calendar"></i> 时间范围：</label>
                <select id="timeRange" class="filter-select">
                    <option value="all">全部时间</option>
                    <option value="month">本月</option>
                    <option value="quarter">本季度</option>
                    <option value="year">本年</option>
                </select>
            </div>
            
            <div class="filter-item">
                <label for="dataType"><i class="fas fa-chart-pie"></i> 数据类型：</label>
                <select id="dataType" class="filter-select">
                    <option value="all">全部数据</option>
                    <option value="day">每日数据</option>
                    <option value="month">每月数据</option>
                </select>
            </div>
            
            <button class="filter-btn">
                <i class="fas fa-filter"></i> 筛选数据
            </button>
        </div>

        <!-- 汇总信息 -->
        <div class="summary-info">
            <div class="summary-card">
                <h5><i class="fas fa-chart-line"></i> 每日赢利趋势</h5>
                <div class="summary-content">
                    <div class="summary-item">
                        <span class="summary-label">最高日赢利：</span>
                        <span class="summary-value">¥ 
                            <% 
                                BigDecimal maxDayProfit = BigDecimal.ZERO;
                                if (dayProfit != null && !dayProfit.isEmpty()) {
                                    for (Profit p : dayProfit) {
                                        if (p.getProfitAmount().compareTo(maxDayProfit) > 0) {
                                            maxDayProfit = p.getProfitAmount();
                                        }
                                    }
                                }
                                out.print(numberFormat.format(maxDayProfit));
                            %>
                        </span>
                    </div>
                    <div class="summary-item">
                        <span class="summary-label">最低日赢利：</span>
                        <span class="summary-value">¥ 
                            <% 
                                BigDecimal minDayProfit = dayProfit.isEmpty() ? BigDecimal.ZERO : dayProfit.get(0).getProfitAmount();
                                if (dayProfit != null && !dayProfit.isEmpty()) {
                                    for (Profit p : dayProfit) {
                                        if (p.getProfitAmount().compareTo(minDayProfit) < 0) {
                                            minDayProfit = p.getProfitAmount();
                                        }
                                    }
                                }
                                out.print(numberFormat.format(minDayProfit));
                            %>
                        </span>
                    </div>
                    <div class="summary-item">
                        <span class="summary-label">数据天数：</span>
                        <span class="summary-value"><%= dayProfit.size() %></span>
                    </div>
                </div>
            </div>
            
            <div class="summary-card">
                <h5><i class="fas fa-chart-bar"></i> 每月赢利趋势</h5>
                <div class="summary-content">
                    <div class="summary-item">
                        <span class="summary-label">最高月赢利：</span>
                        <span class="summary-value">¥ 
                            <% 
                                BigDecimal maxMonthProfit = BigDecimal.ZERO;
                                if (monthProfit != null && !monthProfit.isEmpty()) {
                                    for (Profit p : monthProfit) {
                                        if (p.getProfitAmount().compareTo(maxMonthProfit) > 0) {
                                            maxMonthProfit = p.getProfitAmount();
                                        }
                                    }
                                }
                                out.print(numberFormat.format(maxMonthProfit));
                            %>
                        </span>
                    </div>
                    <div class="summary-item">
                        <span class="summary-label">最低月赢利：</span>
                        <span class="summary-value">¥ 
                            <% 
                                BigDecimal minMonthProfit = monthProfit.isEmpty() ? BigDecimal.ZERO : monthProfit.get(0).getProfitAmount();
                                if (monthProfit != null && !monthProfit.isEmpty()) {
                                    for (Profit p : monthProfit) {
                                        if (p.getProfitAmount().compareTo(minMonthProfit) < 0) {
                                            minMonthProfit = p.getProfitAmount();
                                        }
                                    }
                                }
                                out.print(numberFormat.format(minMonthProfit));
                            %>
                        </span>
                    </div>
                    <div class="summary-item">
                        <span class="summary-label">数据月数：</span>
                        <span class="summary-value"><%= monthProfit.size() %></span>
                    </div>
                </div>
            </div>
        </div>

        <!-- 图表展示 -->
        <div class="chart-container">
            <h4><i class="fas fa-chart-area"></i> 赢利趋势图表</h4>
            <div class="chart-wrapper">
                <canvas id="profitChart"></canvas>
            </div>
        </div>

        <!-- 每日赢利数据 -->
        <div class="data-section">
            <h4><i class="fas fa-calendar-day"></i> 每日赢利数据</h4>
            <table class="profit-table">
                <thead>
                    <tr>
                        <th>日期</th>
                        <th>赢利金额（元）</th>
                        <th>趋势</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (dayProfit != null && !dayProfit.isEmpty()) {
                            BigDecimal previousAmount = null;
                            for (Profit p : dayProfit) {
                                String trendClass = "trend-neutral";
                                if (previousAmount != null) {
                                    int comparison = p.getProfitAmount().compareTo(previousAmount);
                                    if (comparison > 0) {
                                        trendClass = "trend-up";
                                    } else if (comparison < 0) {
                                        trendClass = "trend-down";
                                    }
                                }
                                previousAmount = p.getProfitAmount();
                    %>
                    <tr>
                        <td><%= p.getProfitDate() %></td>
                        <td>¥ <%= numberFormat.format(p.getProfitAmount()) %></td>
                        <td><span class="trend-indicator <%= trendClass %>">
                            <% 
                                if (trendClass.equals("trend-up")) out.print("↗");
                                else if (trendClass.equals("trend-down")) out.print("↘");
                                else out.print("→");
                            %>
                        </span></td>
                    </tr>
                    <% 
                            }
                        } else { 
                    %>
                    <tr>
                        <td colspan="3" style="text-align: center; color: #666; padding: 30px;">暂无每日赢利数据</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>

        <!-- 每月赢利数据 -->
        <div class="data-section">
            <h4><i class="fas fa-calendar-alt"></i> 每月赢利数据</h4>
            <table class="profit-table">
                <thead>
                    <tr>
                        <th>月份</th>
                        <th>赢利金额（元）</th>
                        <th>趋势</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (monthProfit != null && !monthProfit.isEmpty()) {
                            BigDecimal previousAmount = null;
                            for (Profit p : monthProfit) {
                                String trendClass = "trend-neutral";
                                if (previousAmount != null) {
                                    int comparison = p.getProfitAmount().compareTo(previousAmount);
                                    if (comparison > 0) {
                                        trendClass = "trend-up";
                                    } else if (comparison < 0) {
                                        trendClass = "trend-down";
                                    }
                                }
                                previousAmount = p.getProfitAmount();
                    %>
                    <tr>
                        <td><%= p.getProfitDate() %></td>
                        <td>¥ <%= numberFormat.format(p.getProfitAmount()) %></td>
                        <td><span class="trend-indicator <%= trendClass %>">
                            <% 
                                if (trendClass.equals("trend-up")) out.print("↗");
                                else if (trendClass.equals("trend-down")) out.print("↘");
                                else out.print("→");
                            %>
                        </span></td>
                    </tr>
                    <% 
                            }
                        } else { 
                    %>
                    <tr>
                        <td colspan="3" style="text-align: center; color: #666; padding: 30px;">暂无每月赢利数据</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>

    <!-- 赢利装饰元素 -->
    <div class="profit-decor">
        <i class="fas fa-chart-line"></i>
        <i class="fas fa-chart-bar"></i>
        <i class="fas fa-chart-pie"></i>
    </div>

    <!-- 赢利页面专用脚本 -->
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // 表格行悬停效果
            const tableRows = document.querySelectorAll('.profit-table tbody tr');
            tableRows.forEach(row => {
                row.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-2px)';
                });
                
                row.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0)';
                });
            });
            
            // 概览卡片动画
            const overviewCards = document.querySelectorAll('.overview-card');
            overviewCards.forEach(card => {
                card.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-5px)';
                });
                
                card.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0)';
                });
            });
            
            // 数据增长动画
            const overviewValues = document.querySelectorAll('.overview-value');
            overviewValues.forEach(stat => {
                const originalText = stat.textContent;
                if (originalText.includes('¥')) {
                    const target = parseFloat(originalText.replace(/[^0-9.]/g, ''));
                    if (!isNaN(target)) {
                        stat.textContent = '¥ 0';
                        
                        setTimeout(() => {
                            let current = 0;
                            const increment = target / 50;
                            const timer = setInterval(() => {
                                current += increment;
                                if (current >= target) {
                                    current = target;
                                    clearInterval(timer);
                                }
                                
                                stat.textContent = '¥ ' + current.toLocaleString('zh-CN', {
                                    minimumFractionDigits: 2,
                                    maximumFractionDigits: 2
                                });
                            }, 30);
                        }, 500);
                    }
                }
            });
            
            // 创建赢利趋势图表
            const ctx = document.getElementById('profitChart').getContext('2d');
            
            // 准备每日赢利数据
            const dayLabels = [
                <% 
                    if (dayProfit != null && !dayProfit.isEmpty()) {
                        for (int i = 0; i < Math.min(dayProfit.size(), 7); i++) {
                            out.print("'" + dayProfit.get(i).getProfitDate() + "'");
                            if (i < Math.min(dayProfit.size(), 7) - 1) out.print(", ");
                        }
                    }
                %>
            ];
            
            const dayData = [
                <% 
                    if (dayProfit != null && !dayProfit.isEmpty()) {
                        for (int i = 0; i < Math.min(dayProfit.size(), 7); i++) {
                            out.print(dayProfit.get(i).getProfitAmount());
                            if (i < Math.min(dayProfit.size(), 7) - 1) out.print(", ");
                        }
                    }
                %>
            ];
            
            // 准备每月赢利数据
            const monthLabels = [
                <% 
                    if (monthProfit != null && !monthProfit.isEmpty()) {
                        for (int i = 0; i < Math.min(monthProfit.size(), 6); i++) {
                            out.print("'" + monthProfit.get(i).getProfitDate() + "'");
                            if (i < Math.min(monthProfit.size(), 6) - 1) out.print(", ");
                        }
                    }
                %>
            ];
            
            const monthData = [
                <% 
                    if (monthProfit != null && !monthProfit.isEmpty()) {
                        for (int i = 0; i < Math.min(monthProfit.size(), 6); i++) {
                            out.print(monthProfit.get(i).getProfitAmount());
                            if (i < Math.min(monthProfit.size(), 6) - 1) out.print(", ");
                        }
                    }
                %>
            ];
            
            // 创建图表
            const profitChart = new Chart(ctx, {
                type: 'line',
                data: {
                    labels: dayLabels,
                    datasets: [
                        {
                            label: '每日赢利',
                            data: dayData,
                            borderColor: '#3498db',
                            backgroundColor: 'rgba(52, 152, 219, 0.1)',
                            borderWidth: 3,
                            fill: true,
                            tension: 0.4
                        },
                        {
                            label: '每月赢利',
                            data: monthData,
                            borderColor: '#2ecc71',
                            backgroundColor: 'rgba(46, 204, 113, 0.1)',
                            borderWidth: 3,
                            fill: true,
                            tension: 0.4
                        }
                    ]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: 'top',
                            labels: {
                                font: {
                                    size: 14
                                },
                                padding: 20
                            }
                        },
                        tooltip: {
                            mode: 'index',
                            intersect: false,
                            callbacks: {
                                label: function(context) {
                                    let label = context.dataset.label || '';
                                    if (label) {
                                        label += ': ';
                                    }
                                    label += '¥ ' + context.parsed.y.toLocaleString('zh-CN');
                                    return label;
                                }
                            }
                        }
                    },
                    scales: {
                        x: {
                            grid: {
                                color: 'rgba(0, 0, 0, 0.05)'
                            },
                            ticks: {
                                font: {
                                    size: 12
                                }
                            }
                        },
                        y: {
                            beginAtZero: true,
                            grid: {
                                color: 'rgba(0, 0, 0, 0.05)'
                            },
                            ticks: {
                                font: {
                                    size: 12
                                },
                                callback: function(value) {
                                    return '¥ ' + value.toLocaleString('zh-CN');
                                }
                            }
                        }
                    },
                    animation: {
                        duration: 2000,
                        easing: 'easeOutQuart'
                    }
                }
            });
            
            // 筛选功能
            const filterBtn = document.querySelector('.filter-btn');
            const timeRangeSelect = document.getElementById('timeRange');
            const dataTypeSelect = document.getElementById('dataType');
            
            filterBtn.addEventListener('click', function() {
                const timeRange = timeRangeSelect.value;
                const dataType = dataTypeSelect.value;
                
                // 这里可以添加筛选逻辑
                alert(`筛选条件：时间范围-${timeRange}，数据类型-${dataType}`);
                
                // 在实际应用中，这里应该发送AJAX请求获取筛选后的数据
                // 并更新表格和图表
            });
            
            // 模拟数据更新
            setInterval(() => {
                // 随机更新一个概览卡片
                const randomCard = overviewCards[Math.floor(Math.random() * overviewCards.length)];
                const valueElement = randomCard.querySelector('.overview-value');
                const currentText = valueElement.textContent;
                
                if (currentText.includes('¥')) {
                    const currentValue = parseFloat(currentText.replace(/[^0-9.]/g, ''));
                    const changePercent = (Math.random() * 0.1) - 0.05; // -5% 到 +5%
                    const newValue = currentValue * (1 + changePercent);
                    
                    valueElement.textContent = '¥ ' + newValue.toLocaleString('zh-CN', {
                        minimumFractionDigits: 2,
                        maximumFractionDigits: 2
                    });
                }
            }, 30000); // 每30秒更新一次
        });
    </script>
</body>
</html>