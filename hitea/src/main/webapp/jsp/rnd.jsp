<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>研发部门工作平台</title>
    <!-- 引入字体图标库 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <!-- 引入研发部门专用样式 -->
    <link rel="stylesheet" href="${pageContext.request.contextPath }/css/rnd.css">
</head>
<body class="rnd-body">
    <!-- 引入头部 -->
    <jsp:include page="header.jsp">
        <jsp:param name="pageFlag" value="rndPage" />
    </jsp:include>

    <div class="rnd-container">
        <!-- 顶部横幅 -->
        <div class="rnd-header">
            <h3><i class="fas fa-flask"></i> 喜茶研发部门工作平台</h3>
        </div>

        <!-- 欢迎信息卡片 -->
        <div class="welcome-card">
            <h4><i class="fas fa-user-tie"></i> 研发团队欢迎您</h4>
            
            <div class="user-info">
                <div class="user-avatar">
                    <span>${loginEmp.empName.charAt(0)}</span>
                </div>
                <div class="user-details">
                    <h5>${loginEmp.empName}</h5>
                    <p><i class="fas fa-microscope"></i> 研发部门 - ${loginEmp.empPosition}</p>
                    <p><i class="fas fa-calendar-alt"></i> 登录时间：<%= new java.util.Date() %></p>
                </div>
            </div>

            <!-- 研发工作内容展示 -->
            <div class="rnd-works">
                <div class="work-item">
                    <i class="fas fa-lightbulb"></i>
                    <h5>新产品研发</h5>
                    <p>进行市场调研，设计新产品方案，开发原型，测试验证，优化产品设计</p>
                </div>
                
                <div class="work-item">
                    <i class="fas fa-cogs"></i>
                    <h5>老产品改进</h5>
                    <p>分析现有产品问题，优化产品功能，提升性能，降低生产成本</p>
                </div>
                
                <div class="work-item">
                    <i class="fas fa-vial"></i>
                    <h5>实验测试</h5>
                    <p>设计实验方案，执行产品测试，分析测试数据，编写测试报告</p>
                </div>
                
                <div class="work-item">
                    <i class="fas fa-chart-bar"></i>
                    <h5>技术研究</h5>
                    <p>跟踪行业技术趋势，研究新技术应用，进行技术可行性分析</p>
                </div>
            </div>
        </div>

        <!-- 权限说明 -->
        <div class="permission-notice">
            <h5><i class="fas fa-shield-alt"></i> 当前权限说明</h5>
            <p>您目前拥有研发部门相关权限，可以访问以下内容：</p>
            <p>• 研发项目管理</p>
            <p>• 技术文档库</p>
            <p>• 实验数据查看</p>
            <p>• 研发进度跟踪</p>
        </div>

        <!-- 模拟统计数据 -->
        <div class="rnd-stats">
            <div class="stat-card primary">
                <i class="fas fa-project-diagram"></i>
                <h6>在研项目</h6>
                <div class="stat-value">12</div>
            </div>
            
            <div class="stat-card success">
                <i class="fas fa-check-circle"></i>
                <h6>已完成项目</h6>
                <div class="stat-value">48</div>
            </div>
            
            <div class="stat-card warning">
                <i class="fas fa-file-alt"></i>
                <h6>技术专利</h6>
                <div class="stat-value">24</div>
            </div>
            
            <div class="stat-card info">
                <i class="fas fa-users"></i>
                <h6>研发团队</h6>
                <div class="stat-value">36</div>
            </div>
            
            <div class="stat-card danger">
                <i class="fas fa-clock"></i>
                <h6>延期项目</h6>
                <div class="stat-value">3</div>
            </div>
        </div>

        <!-- 研发进度指示器 -->
        <div class="rnd-progress">
            <span class="progress-label">年度研发进度：</span>
            <div class="progress-visual">
                <div class="progress-segment" title="需求分析 30%"></div>
                <div class="progress-segment" title="设计阶段 25%"></div>
                <div class="progress-segment" title="开发阶段 20%"></div>
                <div class="progress-segment" title="测试阶段 15%"></div>
                <div class="progress-segment" title="发布阶段 10%"></div>
                <div class="progress-legend">
                    <span>需求</span>
                    <span>设计</span>
                    <span>开发</span>
                    <span>测试</span>
                    <span>发布</span>
                </div>
            </div>
            <span style="font-size: 16px; font-weight: 700; color: #673ab7;">75%</span>
        </div>

        <!-- 研发项目展示 -->
        <div class="projects-showcase">
            <h5><i class="fas fa-tasks"></i> 重点项目进展</h5>
            <div class="projects-grid">
                <div class="project-item highlight">
                    <div class="project-header">
                        <h6 class="project-title">智能AI助手开发</h6>
                        <span class="project-status status-developing">开发中</span>
                    </div>
                    <p class="project-desc">基于自然语言处理的智能客服系统，支持多轮对话和情感分析</p>
                    <div class="project-progress">
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: 75%"></div>
                        </div>
                        <div class="progress-text">
                            <span>进度</span>
                            <span>75%</span>
                        </div>
                    </div>
                </div>
                
                <div class="project-item">
                    <div class="project-header">
                        <h6 class="project-title">移动端应用优化</h6>
                        <span class="project-status status-testing">测试中</span>
                    </div>
                    <p class="project-desc">优化现有移动应用性能，提升用户体验，修复已知问题</p>
                    <div class="project-progress">
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: 90%"></div>
                        </div>
                        <div class="progress-text">
                            <span>进度</span>
                            <span>90%</span>
                        </div>
                    </div>
                </div>
                
                <div class="project-item warning">
                    <div class="project-header">
                        <h6 class="project-title">云服务平台升级</h6>
                        <span class="project-status status-developing">开发中</span>
                    </div>
                    <p class="project-desc">升级云服务平台架构，支持容器化部署，提升系统稳定性</p>
                    <div class="project-progress">
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: 60%"></div>
                        </div>
                        <div class="progress-text">
                            <span>进度</span>
                            <span>60%</span>
                        </div>
                    </div>
                </div>
                
                <div class="project-item">
                    <div class="project-header">
                        <h6 class="project-title">数据可视化平台</h6>
                        <span class="project-status status-released">已发布</span>
                    </div>
                    <p class="project-desc">企业级数据可视化分析平台，支持多种数据源和图表类型</p>
                    <div class="project-progress">
                        <div class="progress-bar">
                            <div class="progress-fill" style="width: 100%"></div>
                        </div>
                        <div class="progress-text">
                            <span>进度</span>
                            <span>100%</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- 技术栈展示 -->
        <div class="tech-stack">
            <h5><i class="fas fa-code"></i> 核心技术栈</h5>
            <div class="tech-tags">
                <span class="tech-tag frontend">
                    <i class="fab fa-react"></i> React
                </span>
                <span class="tech-tag frontend">
                    <i class="fab fa-vuejs"></i> Vue.js
                </span>
                <span class="tech-tag backend">
                    <i class="fab fa-java"></i> Java Spring
                </span>
                <span class="tech-tag backend">
                    <i class="fab fa-python"></i> Python
                </span>
                <span class="tech-tag database">
                    <i class="fas fa-database"></i> MySQL
                </span>
                <span class="tech-tag database">
                    <i class="fas fa-database"></i> MongoDB
                </span>
                <span class="tech-tag tool">
                    <i class="fab fa-docker"></i> Docker
                </span>
                <span class="tech-tag tool">
                    <i class="fab fa-git-alt"></i> Git
                </span>
                <span class="tech-tag tool">
                    <i class="fab fa-jenkins"></i> Jenkins
                </span>
                <span class="tech-tag">
                    <i class="fas fa-robot"></i> AI/ML
                </span>
            </div>
        </div>
    </div>

    <!-- 研发装饰元素 -->
    <div class="rnd-decor">
        <i class="fas fa-atom"></i>
        <i class="fas fa-microchip"></i>
        <i class="fas fa-code"></i>
    </div>
    
    <!-- 原子结构动画 -->
    <div class="atom-animation">
        <div class="atom-core"></div>
        <div class="atom-orbit">
            <div class="atom-electron"></div>
        </div>
        <div class="atom-orbit">
            <div class="atom-electron"></div>
        </div>
        <div class="atom-orbit">
            <div class="atom-electron"></div>
        </div>
    </div>

    <!-- 研发页面专用脚本 -->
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
                        
                        stat.textContent = Math.round(current);
                    }, 30);
                }, 500);
            });
            
            // 项目项点击效果
            const projectItems = document.querySelectorAll('.project-item');
            projectItems.forEach(item => {
                item.addEventListener('click', function() {
                    this.classList.toggle('selected');
                    this.style.transform = this.classList.contains('selected') ? 'scale(1.02)' : 'scale(1)';
                });
            });
            
            // 技术标签悬停效果
            const techTags = document.querySelectorAll('.tech-tag');
            techTags.forEach(tag => {
                tag.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-2px)';
                });
                
                tag.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0)';
                });
            });
            
            // 模拟进度条动画
            const progressFills = document.querySelectorAll('.progress-fill');
            progressFills.forEach(fill => {
                const currentWidth = fill.style.width;
                fill.style.width = '0';
                
                setTimeout(() => {
                    fill.style.width = currentWidth;
                }, 300);
            });
            
            // 模拟研发数据实时更新
            setInterval(() => {
                const delayedProjects = document.querySelector('.rnd-stats .stat-card.danger .stat-value');
                if (delayedProjects) {
                    const currentValue = parseInt(delayedProjects.textContent);
                    const newValue = Math.max(0, currentValue + Math.floor(Math.random() * 3) - 1);
                    delayedProjects.textContent = newValue;
                }
                
                // 随机更新一个项目进度
                const randomProgress = document.querySelectorAll('.progress-fill')[Math.floor(Math.random() * 4)];
                if (randomProgress) {
                    const currentWidth = parseInt(randomProgress.style.width);
                    const newWidth = Math.min(100, Math.max(0, currentWidth + Math.floor(Math.random() * 6) - 3));
                    randomProgress.style.width = newWidth + '%';
                    randomProgress.parentElement.nextElementSibling.querySelector('span:last-child').textContent = newWidth + '%';
                }
            }, 10000); // 每10秒更新一次
        });
    </script>
</body>
</html>