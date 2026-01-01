package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.EmployeeDaoImpl;
import model.Employee;

/**
 * 修改密码Servlet：支持老板、经理、普通员工全角色使用
 */
@WebServlet("/changePassword")
public class ChangePasswordServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EmployeeDaoImpl empDao = new EmployeeDaoImpl();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. 设置编码
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 2. 获取表单参数
        String empUsername = request.getParameter("empUsername"); // 当前用户账号（隐藏域传递）
        String oldPassword = request.getParameter("oldPassword"); // 原密码
        String newPassword = request.getParameter("newPassword"); // 新密码

        // 3. 获取Session中的用户信息，校验用户是否登录
        HttpSession session = request.getSession();
        Employee loginEmp = (Employee) session.getAttribute("loginEmp");
        if (loginEmp == null || !empUsername.equals(loginEmp.getEmpUsername())) {
            // 未登录或账号不一致，跳转登录页
            request.setAttribute("msg", "请先登录后再修改密码！");
            request.getRequestDispatcher("/jsp/login.jsp").forward(request, response);
            return;
        }

        // 4. 校验原密码是否正确
        Employee emp = empDao.login(empUsername, oldPassword);
        if (emp == null) {
            // 原密码错误，返回个人信息页并提示
            request.setAttribute("pwdMsg", "原密码输入错误，请重新输入！");
            request.setAttribute("pwdType", "error");
            // 根据用户角色跳转对应个人信息页
            forwardToPersonalPage(loginEmp, request, response);
            return;
        }

        // 5. 执行密码修改操作（更新数据库）
        int result = updateEmpPassword(empUsername, newPassword);
        if (result > 0) {
            // 密码修改成功，更新Session中的密码信息（避免登录状态异常）
            loginEmp.setEmpPassword(newPassword);
            session.setAttribute("loginEmp", loginEmp);

            request.setAttribute("pwdMsg", "密码修改成功！请使用新密码登录！");
            request.setAttribute("pwdType", "success");
        } else {
            // 密码修改失败
            request.setAttribute("pwdMsg", "密码修改失败，请重试！");
            request.setAttribute("pwdType", "error");
        }

        // 6. 跳转回对应个人信息页
        forwardToPersonalPage(loginEmp, request, response);
    }

    /**
     * 更新用户密码（数据库操作）
     * @param empUsername 用户账号
     * @param newPassword 新密码
     * @return 受影响行数
     */
    private int updateEmpPassword(String empUsername, String newPassword) {
        // 可直接在EmployeeDaoImpl中新增updatePwd方法，此处先实现核心逻辑
        EmployeeDaoImpl empDao = new EmployeeDaoImpl();
        // 1. 查询用户信息
        Employee emp = empDao.findEmpByUsername(empUsername); // 需在EmployeeDaoImpl中新增该方法（见下方补充）
        if (emp == null) {
            return 0;
        }
        // 2. 执行更新
        return empDao.updateEmpPassword(empUsername, newPassword);
    }

    /**
     * 根据用户角色跳转对应个人信息页（简化分支逻辑，全角色兼容）
     * @param emp 当前登录用户
     * @param request 请求对象
     * @param response 响应对象
     * @throws ServletException 异常
     * @throws IOException 异常
     */
    private void forwardToPersonalPage(Employee emp, HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String position = emp.getEmpPosition();
        String targetPage = "";

        // 按角色分配对应个人信息页
        if ("老板".equals(position)) {
            targetPage = "/jsp/emp_index.jsp";
        } else if ("人事部门经理".equals(position) || "部门经理".equals(position)) {
            targetPage = "/jsp/emp_index.jsp";
        } else if ("普通员工".equals(position)) {
            targetPage = "/jsp/emp_index.jsp";
        } else {
            targetPage = "/jsp/emp_index.jsp"; // 兜底页面
        }

        // 转发到个人信息页
        request.getRequestDispatcher(targetPage).forward(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // GET请求直接跳转个人信息页
        HttpSession session = request.getSession();
        Employee loginEmp = (Employee) session.getAttribute("loginEmp");
        if (loginEmp == null) {
            request.getRequestDispatcher("/jsp/login.jsp").forward(request, response);
            return;
        }
        forwardToPersonalPage(loginEmp, request, response);
    }
}