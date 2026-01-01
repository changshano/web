// 经理首页统一交互逻辑（高级简化：单一入口，复用方法）
window.onload = function() {
    // 功能卡片点击提示（统一处理，无需为每个卡片写单独逻辑）
    bindFunctionCardClick();
    // 初始化页面标题（动态适配部门）
    initPageTitle();
};

// 绑定功能卡片点击事件（批量处理，简化代码）
function bindFunctionCardClick() {
    const functionCards = document.querySelectorAll('.function-card');
    functionCards.forEach(card => {
        card.addEventListener('click', function() {
            const cardTitle = this.querySelector('.card-title').innerText;
            const deptName = document.getElementById('deptName').value;
            // 统一跳转逻辑：根据卡片标题跳转对应功能
            jumpToFunctionPage(cardTitle, deptName);
        });
    });
}

// 动态初始化页面标题（适配不同部门）
function initPageTitle() {
    const deptName = document.getElementById('deptName').value;
    document.title = deptName + ' - 经理首页';
}

// 统一功能跳转方法（简化多分支逻辑，便于维护）
function jumpToFunctionPage(cardTitle, deptName) {
    const contextPath = getContextPath();
    let targetUrl = '';

    // 根据卡片标题匹配跳转地址
    switch (cardTitle) {
        case '员工管理':
            targetUrl = contextPath + '/jsp/emp_manage.jsp';
            break;
        case '部门报表':
            targetUrl = contextPath + '/jsp/dept_report.jsp';
            break;
        case '权限配置':
            targetUrl = contextPath + '/jsp/permission_config.jsp';
            break;
        default:
            return;
    }

    // 统一跳转
    window.location.href = targetUrl;
}

// 获取项目上下文路径（通用方法，复用性强）
function getContextPath() {
    const pathName = window.location.pathname;
    const index = pathName.indexOf('/', 1);
    return pathName.substring(0, index);
}