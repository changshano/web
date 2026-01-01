package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.EmployeeDaoImpl;
import model.Employee;

public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EmployeeDaoImpl empDao = new EmployeeDaoImpl();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 1. 获取登录参数
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // 2. 登录校验
        Employee emp = empDao.login(username, password);
        if (emp == null) {
            request.setAttribute("msg", "账号或密码错误！");
            request.getRequestDispatcher("/jsp/login.jsp").forward(request, response);
            return;
        }

        // 3. 校验员工状态
        if (emp.getEmpStatus() == 0) {
            request.setAttribute("msg", "该账号已禁用（员工已离职）！");
            request.getRequestDispatcher("/jsp/login.jsp").forward(request, response);
            return;
        }

        // 4. 存储用户信息到Session
        HttpSession session = request.getSession();
        session.setAttribute("loginEmp", emp);

        // 5. 统一跳转逻辑（高级简化：按角色分类，减少冗余分支）
        String targetUrl = getTargetUrlByRole(emp);
        response.sendRedirect(request.getContextPath() + targetUrl);
    }

    /**
     * 按角色获取跳转地址（高级方法：封装逻辑，便于维护和扩展）
     * @param emp 登录员工对象
     * @return 跳转路径
     */
    private String getTargetUrlByRole(Employee emp) {
        String position = emp.getEmpPosition();
        // 老板角色
        if ("老板".equals(position)) {
            return "/jsp/boss_index.jsp";
        }
        // 所有经理角色（人事部门经理、部门经理）统一跳转经理首页
        else if ("人事部门经理".equals(position) || "部门经理".equals(position)) {
            return "/jsp/manager_index.jsp";
        }
        // 普通员工角色（按部门跳转）
        else if ("普通员工".equals(position)) {
            String dept = emp.getEmpDepartment();
            return switch (dept) {
                case "销售部门" -> "/jsp/sales.jsp";
                case "仓库管理" -> "/jsp/warehouse.jsp";
                case "采购部门" -> "/jsp/purchase.jsp";
                case "研发部门" -> "/jsp/rnd.jsp";
                case "财务部门" -> "/jsp/finance.jsp";
                case "人事部门" -> "/jsp/hr.jsp";
                default -> "/jsp/emp_index.jsp";
            };
        }
        // 默认跳转个人中心
        else {
            return "/jsp/emp_index.jsp";
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/jsp/login.jsp").forward(request, response);
    }
}