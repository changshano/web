<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!-- 无权限弹窗 -->
<div class="permission-modal" id="permissionModal">
    <div class="modal-content">
        <p>无相关权限，无法操作！</p>
        <button onclick="closeModal()">确定</button>
    </div>
</div>

<!-- 退出登录确认弹窗 -->
<div class="permission-modal" id="logoutModal" style="display: none;">
    <div class="modal-content" style="height: 160px; padding-top: 40px;">
        <p style="color: #2c3e50; margin-bottom: 20px;">确定要退出登录吗？</p>
        <div style="display: flex; justify-content: center; gap: 20px;">
            <button onclick="closeLogoutModal()" class="btn btn-primary" style="border: none; padding: 8px 15px;">取消</button>
            <button onclick="confirmLogout()" class="btn btn-danger" style="border: none; padding: 8px 15px;">确定退出</button>
        </div>
    </div>
</div>

<!-- 顶部导航 -->
<div class="header">
    <ul style="display: flex; justify-content: space-between; align-items: center; width: 95%; margin: 0 auto;">
        <!-- 左侧部门导航 -->
        <li style="list-style: none; display: flex; gap: 40px; margin-left: 0;">
            <a href="${pageContext.request.contextPath }/jsp/sales.jsp" onclick="return checkPermissionBeforeJump('salesPage')">销售部门</a>
            <a href="${pageContext.request.contextPath }/jsp/warehouse.jsp" onclick="return checkPermissionBeforeJump('warehousePage')">仓库管理</a>
            <a href="${pageContext.request.contextPath }/jsp/purchase.jsp" onclick="return checkPermissionBeforeJump('purchasePage')">采购部门</a>
            <a href="${pageContext.request.contextPath }/jsp/rnd.jsp" onclick="return checkPermissionBeforeJump('rndPage')">研发部门</a>
            <a href="${pageContext.request.contextPath }/jsp/finance.jsp" onclick="return checkPermissionBeforeJump('financePage')">财务部门</a>
            <a href="${pageContext.request.contextPath }/jsp/hr.jsp" onclick="return checkPermissionBeforeJump('hrPage')">人事部门</a>
        </li>
        <!-- 个人信息 + 退出登录 -->
        <li style="list-style: none; margin-right: 0; display: flex; gap: 30px; align-items: center;">
            <a href="javascript:void(0);" onclick="jumpToPersonalHome()" style="color: #fff; text-decoration: none; font-size: 16px;">
                个人信息
            </a>
            <a href="javascript:void(0);" onclick="showLogoutModal()" style="color: #fff; text-decoration: none; font-size: 16px;">
                退出登录
            </a>
        </li>
    </ul>
</div>

<!-- 用户职务和页面标识 -->
<input type="hidden" id="userPosition" value="${loginEmp.empPosition }">
<input type="hidden" id="userDept" value="${loginEmp.empDepartment }">
<input type="hidden" id="pageFlag" value="${pageFlag }">

<!-- 引入权限脚本 -->
<script type="text/javascript" src="${pageContext.request.contextPath }/js/permission.js"></script>
<script type="text/javascript">
    // 显示无权限弹窗
    function showNoPermissionMsg() {
        document.getElementById("permissionModal").style.display = "block";
    }

    // 关闭无权限弹窗
    function closeModal() {
        document.getElementById("permissionModal").style.display = "none";
    }

    // 跳转前权限校验
    function checkPermissionBeforeJump(pageFlag) {
        var userPosition = document.getElementById("userPosition").value;
        var userDept = document.getElementById("userDept").value;
        if (!checkPermission(userPosition, pageFlag, userDept)) {
            showNoPermissionMsg();
            return false;
        }
        return true;
    }

    // 核心权限校验逻辑
    function checkPermission(position, pageFlag, userDept) {
        // 老板拥有所有权限
        if (position === "老板") {
            return true;
        }

        // 经理权限：员工管理页面 + 本部门主页
        if (position === "人事部门经理" || position === "部门经理") {
            var empManagePages = ["deptEmpPage", "registerPage", "empStatusPage", "importExportPage"];
            var deptPageMap = {
                "销售部门": "salesPage",
                "仓库管理": "warehousePage",
                "采购部门": "purchasePage",
                "研发部门": "rndPage",
                "财务部门": "financePage",
                "人事部门": "hrPage"
            };
            var selfDeptPage = deptPageMap[userDept];
            return empManagePages.includes(pageFlag) || pageFlag === selfDeptPage;
        }

        // 【核心修改】普通员工权限：仅能访问本部门主页 + 个人信息页
        if (position === "普通员工") {
            // 1. 部门名称与部门页面标识的映射（与经理权限保持一致，确保匹配准确）
            var deptPageMap = {
                "销售部门": "salesPage",
                "仓库管理": "warehousePage",
                "采购部门": "purchasePage",
                "研发部门": "rndPage",
                "财务部门": "financePage",
                "人事部门": "hrPage"
            };
            // 2. 获取当前普通员工对应的本部门页面标识
            var selfDeptPage = deptPageMap[userDept];
            // 3. 权限判断：仅允许访问 本部门主页 OR 个人信息页
            return pageFlag === selfDeptPage || pageFlag === "personalInfoPage";
        }

        return false;
    }

    // 页面加载初始化
    window.onload = function() {
        var pageFlag = document.getElementById("pageFlag")?.value;
        var userPosition = document.getElementById("userPosition")?.value;
        var userDept = document.getElementById("userDept")?.value;
        
        if (pageFlag && userPosition && !checkPermission(userPosition, pageFlag, userDept)) {
            showNoPermissionMsg();
        }
    };

    // 个人信息点击跳转对应个人信息页
    function jumpToPersonalHome() {
        var userPosition = document.getElementById("userPosition").value;
        var contextPath = "${pageContext.request.contextPath}";

        if (userPosition === "老板") {
            window.location.href = contextPath + "/jsp/boss_index.jsp";
        } else if (userPosition === "人事部门经理" || userPosition === "部门经理") {
            window.location.href = contextPath + "/jsp/manager_index.jsp";
        } else if (userPosition === "普通员工") {
            window.location.href = contextPath + "/jsp/emp_index.jsp";
        } else {
            window.location.href = contextPath + "/jsp/emp_index.jsp";
        }
    }

    // 显示退出登录确认弹窗
    function showLogoutModal() {
        document.getElementById("logoutModal").style.display = "block";
    }

    // 关闭退出登录确认弹窗
    function closeLogoutModal() {
        document.getElementById("logoutModal").style.display = "none";
    }

    // 确认退出登录
    function confirmLogout() {
        var contextPath = "${pageContext.request.contextPath}";
        window.location.href = contextPath + "/jsp/login.jsp";
        // 可选：跳转LogoutServlet注销Session
        // window.location.href = contextPath + "/logout";
    }
</script>