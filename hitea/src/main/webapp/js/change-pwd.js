// 页面加载完成后初始化
window.onload = function() {
    // 绑定密码修改表单提交事件
    bindPwdFormSubmit();
    // 初始化表单重置
    initPwdForm();
};

// 绑定表单提交事件（阻止默认提交，先做前端校验）
function bindPwdFormSubmit() {
    const pwdForm = document.getElementById("pwdModifyForm");
    if (pwdForm) {
        pwdForm.addEventListener("submit", function(e) {
            // 阻止表单默认提交行为
            e.preventDefault();
            // 执行前端校验
            if (validatePwdForm()) {
                // 校验通过，提交表单
                this.submit();
            }
        });
    }
}

// 前端密码表单校验（避免无效请求）
function validatePwdForm() {
    const oldPwd = document.getElementById("oldPassword").value.trim();
    const newPwd = document.getElementById("newPassword").value.trim();
    const confirmPwd = document.getElementById("confirmPassword").value.trim();
    const msgDiv = document.getElementById("pwdMsg");

    // 清空之前的提示消息
    msgDiv.className = "pwd-msg";
    msgDiv.innerText = "";

    // 1. 校验原密码不能为空
    if (oldPwd === "") {
        msgDiv.className = "pwd-msg error-msg";
        msgDiv.innerText = "原密码不能为空！";
        return false;
    }

    // 2. 校验新密码不能为空且长度不小于6位
    if (newPwd === "" || newPwd.length < 6) {
        msgDiv.className = "pwd-msg error-msg";
        msgDiv.innerText = "新密码不能为空，且长度不能少于6位！";
        return false;
    }

    // 3. 校验确认密码与新密码一致
    if (confirmPwd !== newPwd) {
        msgDiv.className = "pwd-msg error-msg";
        msgDiv.innerText = "确认密码与新密码不一致，请重新输入！";
        return false;
    }

    // 4. 校验新密码与原密码不能相同
    if (oldPwd === newPwd) {
        msgDiv.className = "pwd-msg error-msg";
        msgDiv.innerText = "新密码不能与原密码相同，请更换密码！";
        return false;
    }

    return true;
}

// 初始化密码表单（清空输入框）
function initPwdForm() {
    const pwdForm = document.getElementById("pwdModifyForm");
    if (pwdForm) {
        pwdForm.reset();
    }
}