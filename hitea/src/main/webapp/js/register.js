// 页面加载完成后执行初始化操作
window.onload = function() {
    // 1. 获取最新工号（通过后端接口传递的全局变量，由JSP后台赋值）
    var latestEmpNo = window.latestEmpNo || "000001"; // 兜底默认值
    
    // 2. 填充工号到输入框
    var empNoInput = document.getElementById("empNo");
    if (empNoInput) {
        empNoInput.value = latestEmpNo;
    }
    
    // 3. 自动同步工号到账号（确保账号=工号）
    var empUsernameInput = document.getElementById("empUsername");
    if (empUsernameInput && empNoInput) {
        empUsernameInput.value = empNoInput.value;
        
        // 兜底监听：若工号有异常变化（实际只读，此处为冗余保障）
        empNoInput.addEventListener("change", function() {
            empUsernameInput.value = this.value;
        });
    }
};