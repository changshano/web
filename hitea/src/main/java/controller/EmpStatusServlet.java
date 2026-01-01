package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.Employee;
import service.EmployeeService;
import service.EmployeeServiceImpl;
import util.PermissionUtil;

/**
 * 员工状态修改控制器
 */
public class EmpStatusServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EmployeeService empService = new EmployeeServiceImpl();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 权限校验
        HttpSession session = request.getSession();
        Employee loginEmp = (Employee) session.getAttribute("loginEmp");
        if (loginEmp == null || !PermissionUtil.checkPermission(loginEmp.getEmpPosition(), "离职标注")) {
            request.setAttribute("msg", "无修改员工状态权限！");
            request.getRequestDispatcher("/jsp/emp_manage.jsp").forward(request, response);
            return;
        }

        // 获取参数
        String empNo = request.getParameter("empNo");
        int status = Integer.parseInt(request.getParameter("status"));

        // 修改状态
        int result = empService.updateEmpStatus(empNo, status);

        if (result > 0) {
            request.setAttribute("msg", "状态修改成功！");
        } else {
            request.setAttribute("msg", "状态修改失败！");
        }

        // 跳转回员工管理页面
        if ("老板".equals(loginEmp.getEmpPosition())) {
            request.getRequestDispatcher("/jsp/emp_manage.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("/jsp/emp_manage.jsp").forward(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }
}