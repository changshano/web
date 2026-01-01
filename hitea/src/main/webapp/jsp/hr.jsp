<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>喜茶人事部门工作平台</title>
    <!-- 引入字体图标库 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <!-- 引入人事部门专用样式 -->
    <link rel="stylesheet" href="${pageContext.request.contextPath }/css/hr.css">
</head>
<body class="hr-body">
    <!-- 引入头部 -->
    <jsp:include page="header.jsp">
        <jsp:param name="pageFlag" value="hrPage" />
    </jsp:include>

    <div class="hr-container">
        <!-- 顶部横幅 -->
        <div class="hr-header">
            <h3><i class="fas fa-users"></i> 喜茶人事部门工作平台</h3>
        </div>

        <!-- 欢迎信息卡片 -->
        <div class="welcome-card">
            <h4><i class="fas fa-user-tie"></i> 人事团队欢迎您</h4>
            
            <div class="user-info">
                <div class="user-avatar">
                    <span>${loginEmp.empName.charAt(0)}</span>
                </div>
                <div class="user-details">
                    <h5>${loginEmp.empName}</h5>
                    <p><i class="fas fa-user-friends"></i> 人事部门 - ${loginEmp.empPosition}</p>
                    <p><i class="fas fa-calendar-alt"></i> 登录时间：<%= new java.util.Date() %></p>
                </div>
            </div>

            <!-- 人事工作内容展示 -->
            <div class="hr-works">
                <div class="work-item">
                    <i class="fas fa-user-plus"></i>
                    <h5>员工招聘</h5>
                    <p>发布招聘信息，筛选简历，安排面试，评估候选人，发放录用通知</p>
                </div>
                
                <div class="work-item">
                    <i class="fas fa-id-card"></i>
                    <h5>入职办理</h5>
                    <p>办理新员工入职手续，签订劳动合同，发放员工手册，安排入职培训</p>
                </div>
                
                <div class="work-item">
                    <i class="fas fa-user-check"></i>
                    <h5>账号注册</h5>
                    <p>为新员工创建系统账号，分配权限，设置初始密码，进行系统培训</p>
                </div>
                
                <div class="work-item">
                    <i class="fas fa-user-minus"></i>
                    <h5>离职处理</h5>
                    <p>办理员工离职手续，进行离职面谈，结算薪资，办理工作交接</p>
                </div>
                
                <div class="work-item">
                    <i class="fas fa-folder-open"></i>
                    <h5>档案管理</h5>
                    <p>管理员工档案，更新员工信息，维护人事数据库，确保信息准确</p>
                </div>
            </div>
        </div>

        <!-- 权限说明 -->
        <div class="permission-notice">
            <h5><i class="fas fa-shield-alt"></i> 当前权限说明</h5>
            <p>您目前拥有人事部门相关权限，可以访问以下内容：</p>
            <p>• 员工信息管理</p>
            <p>• 招聘流程管理</p>
            <p>• 员工档案查询</p>
            <p>• 人事统计分析</p>
        </div>

        <!-- 模拟统计数据 -->
        <div class="hr-stats">
            <div class="stat-card primary">
                <i class="fas fa-users"></i>
                <h6>员工总数</h6>
                <div class="stat-value">248</div>
            </div>
            
            <div class="stat-card success">
                <i class="fas fa-user-plus"></i>
                <h6>本月入职</h6>
                <div class="stat-value">12</div>
            </div>
            
            <div class="stat-card warning">
                <i class="fas fa-user-minus"></i>
                <h6>本月离职</h6>
                <div class="stat-value">3</div>
            </div>
            
            <div class="stat-card info">
                <i class="fas fa-briefcase"></i>
                <h6>在招岗位</h6>
                <div class="stat-value">8</div>
            </div>
            
            <div class="stat-card danger">
                <i class="fas fa-exclamation-triangle"></i>
                <h6>紧急招聘</h6>
                <div class="stat-value">2</div>
            </div>
            
            <div class="stat-card secondary">
                <i class="fas fa-chart-line"></i>
                <h6>离职率</h6>
                <div class="stat-value">2.5%</div>
            </div>
        </div>

        <!-- 员工统计图表 -->
        <div class="employee-stats">
            <h5><i class="fas fa-chart-pie"></i> 员工结构分布</h5>
            <div class="stats-chart">
                <span class="stats-label">员工类别：</span>
                <div class="stats-visual">
                    <div class="stats-segment" title="正式员工 60%"></div>
                    <div class="stats-segment" title="试用期员工 25%"></div>
                    <div class="stats-segment" title="实习生 10%"></div>
                    <div class="stats-segment" title="兼职员工 5%"></div>
                    <div class="stats-legend">
                        <span>正式</span>
                        <span>试用</span>
                        <span>实习</span>
                        <span>兼职</span>
                    </div>
                </div>
            </div>
        </div>

        <!-- 招聘进展展示 -->
        <div class="recruitment-progress">
            <h5><i class="fas fa-bullhorn"></i> 招聘进展</h5>
            <div class="progress-grid">
                <div class="progress-item urgent">
                    <div class="progress-header">
                        <h6 class="progress-title">Java高级开发工程师</h6>
                        <span class="progress-status status-recruiting">招聘中</span>
                    </div>
                    <p class="progress-content">紧急招聘，需要5年以上Java开发经验，熟悉Spring Cloud</p>
                    <div class="progress-bar">
                        <div class="progress-fill" style="width: 60%"></div>
                    </div>
                    <div class="progress-text">
                        <span>进度</span>
                        <span>60% (3/5)</span>
                    </div>
                </div>
                
                <div class="progress-item">
                    <div class="progress-header">
                        <h6 class="progress-title">前端开发工程师</h6>
                        <span class="progress-status status-interviewing">面试中</span>
                    </div>
                    <p class="progress-content">需要3年以上React开发经验，熟悉TypeScript和Vue</p>
                    <div class="progress-bar">
                        <div class="progress-fill" style="width: 80%"></div>
                    </div>
                    <div class="progress-text">
                        <span>进度</span>
                        <span>80% (4/5)</span>
                    </div>
                </div>
                
                <div class="progress-item active">
                    <div class="progress-header">
                        <h6 class="progress-title">产品经理</h6>
                        <span class="progress-status status-offered">发Offer</span>
                    </div>
                    <p class="progress-content">需要5年以上互联网产品经验，熟悉敏捷开发流程</p>
                    <div class="progress-bar">
                        <div class="progress-fill" style="width: 100%"></div>
                    </div>
                    <div class="progress-text">
                        <span>进度</span>
                        <span>100% (1/1)</span>
                    </div>
                </div>
                
                <div class="progress-item">
                    <div class="progress-header">
                        <h6 class="progress-title">UI设计师</h6>
                        <span class="progress-status status-recruiting">招聘中</span>
                    </div>
                    <p class="progress-content">需要3年以上UI设计经验，熟练使用Figma和Sketch</p>
                    <div class="progress-bar">
                        <div class="progress-fill" style="width: 40%"></div>
                    </div>
                    <div class="progress-text">
                        <span>进度</span>
                        <span>40% (2/5)</span>
                    </div>
                </div>
            </div>
        </div>

        <!-- 员工档案概览 -->
        <div class="employee-overview">
            <h5><i class="fas fa-id-card"></i> 员工档案概览</h5>
            <div class="overview-grid">
                <div class="overview-item">
                    <div class="overview-icon">
                        <i class="fas fa-birthday-cake"></i>
                    </div>
                    <div class="overview-info">
                        <h6>本月生日</h6>
                        <p>当月过生日的员工</p>
                    </div>
                    <span class="overview-value">8</span>
                </div>
                
                <div class="overview-item warning">
                    <div class="overview-icon">
                        <i class="fas fa-clock"></i>
                    </div>
                    <div class="overview-info">
                        <h6>合同到期</h6>
                        <p>本月合同到期的员工</p>
                    </div>
                    <span class="overview-value">5</span>
                </div>
                
                <div class="overview-item">
                    <div class="overview-icon">
                        <i class="fas fa-award"></i>
                    </div>
                    <div class="overview-info">
                        <h6>司龄3年+</h6>
                        <p>司龄超过3年的员工</p>
                    </div>
                    <span class="overview-value">86</span>
                </div>
                
                <div class="overview-item danger">
                    <div class="overview-icon">
                        <i class="fas fa-calendar-times"></i>
                    </div>
                    <div class="overview-info">
                        <h6>年假将到期</h6>
                        <p>年假将在1个月内到期的员工</p>
                    </div>
                    <span class="overview-value">12</span>
                </div>
            </div>
        </div>
    </div>

    <!-- 人事装饰元素 -->
    <div class="hr-decor">
        <i class="fas fa-users"></i>
        <i class="fas fa-id-card"></i>
        <i class="fas fa-briefcase"></i>
    </div>
    
    <!-- 人物动画 -->
    <div class="people-animation">
        <div class="person">👤</div>
        <div class="person">👥</div>
        <div class="person">👤</div>
        <div class="person">👥</div>
    </div>

    <!-- 人事页面专用脚本 -->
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
                        
                        if (originalText.includes('%')) {
                            stat.textContent = current.toFixed(1) + '%';
                        } else {
                            stat.textContent = Math.round(current);
                        }
                    }, 30);
                }, 500);
            });
            
            // 招聘项点击效果
            const progressItems = document.querySelectorAll('.progress-item');
            progressItems.forEach(item => {
                item.addEventListener('click', function() {
                    this.classList.toggle('selected');
                    this.style.transform = this.classList.contains('selected') ? 'scale(1.02)' : 'scale(1)';
                });
            });
            
            // 概览项悬停效果
            const overviewItems = document.querySelectorAll('.overview-item');
            overviewItems.forEach(item => {
                item.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateX(5px)';
                });
                
                item.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateX(0)';
                });
            });
            
            // 员工统计图表动画
            const statsSegments = document.querySelectorAll('.stats-segment');
            statsSegments.forEach(segment => {
                const currentWidth = segment.style.width;
                segment.style.width = '0';
                
                setTimeout(() => {
                    segment.style.width = currentWidth;
                }, 300);
            });
            
            // 进度条动画
            const progressFills = document.querySelectorAll('.progress-fill');
            progressFills.forEach(fill => {
                const currentWidth = fill.style.width;
                fill.style.width = '0';
                
                setTimeout(() => {
                    fill.style.width = currentWidth;
                }, 500);
            });
            
            // 模拟人事数据实时更新
            setInterval(() => {
                const urgentRecruitment = document.querySelector('.hr-stats .stat-card.danger .stat-value');
                if (urgentRecruitment) {
                    const currentValue = parseInt(urgentRecruitment.textContent);
                    const newValue = Math.max(0, Math.min(5, currentValue + Math.floor(Math.random() * 3) - 1));
                    urgentRecruitment.textContent = newValue;
                }
                
                // 随机更新一个招聘进度
                const randomProgress = document.querySelectorAll('.progress-fill')[Math.floor(Math.random() * 4)];
                if (randomProgress) {
                    const currentWidth = parseInt(randomProgress.style.width);
                    const newWidth = Math.min(100, Math.max(0, currentWidth + Math.floor(Math.random() * 6) - 3));
                    randomProgress.style.width = newWidth + '%';
                    randomProgress.parentElement.nextElementSibling.querySelector('span:last-child').textContent = 
                        newWidth + '% (' + Math.round(newWidth/20) + '/5)';
                }
            }, 15000); // 每15秒更新一次
            
            // 模拟员工生日提醒
            setTimeout(() => {
                const birthdayCount = document.querySelector('.employee-overview .overview-item:nth-child(1) .overview-value');
                if (birthdayCount) {
                    const current = parseInt(birthdayCount.textContent);
                    const newCount = Math.max(0, current + Math.floor(Math.random() * 3) - 1);
                    birthdayCount.textContent = newCount;
                }
            }, 10000);
        });
    </script>
</body>
</html>