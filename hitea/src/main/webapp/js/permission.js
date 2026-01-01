// 显示无权限弹窗
function showNoPermissionMsg() {
    document.getElementById("permissionModal").style.display = "block";
}

// 关闭弹窗
function closeModal() {
    document.getElementById("permissionModal").style.display = "none";
}

// 跳转前权限校验
function checkPermissionBeforeJump(pageFlag) {
    var userPosition = document.getElementById("userPosition").value;
    if (!checkPermission(userPosition, pageFlag)) {
        showNoPermissionMsg();
        return false;
    }
    return true;
}

// 核心权限校验逻辑（移除productionPage，新增hrPage）
function checkPermission(position, pageFlag) {
    // 老板拥有所有权限
    if (position === "老板") {
        return true;
    }

    // 经理权限
    if (position === "人事部门经理" || position === "部门经理") {
        var allowPages = ["deptEmpPage", "registerPage", "empStatusPage", "importExportPage"];
        return allowPages.includes(pageFlag);
    }

    // 普通员工仅能访问个人页面和本部门页面（移除productionPage，新增hrPage）
    if (position === "普通员工") {
        var deptPages = ["salesPage", "warehousePage", "purchasePage", "rndPage", "financePage", "hrPage", "personalInfoPage"];
        return deptPages.includes(pageFlag);
    }

    return false;
}

// 页面加载初始化
window.onload = function() {
    var pageFlagEl = document.getElementById("pageFlag");
    var pageFlag = pageFlagEl ? pageFlagEl.value : undefined;
    
    var userPositionEl = document.getElementById("userPosition");
    var userPosition = userPositionEl ? userPositionEl.value : undefined;
    
    if (pageFlag && userPosition && !checkPermission(userPosition, pageFlag)) {
        showNoPermissionMsg();
    }
};