package controller;

import java.io.IOException;
import java.util.Date;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import dao.EmployeeDaoImpl;
import model.Employee;

public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EmployeeDaoImpl empDao = new EmployeeDaoImpl();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. 设置编码
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 2. 获取表单参数（工号已前端自动填充，账号自动等于工号）
        String empNo = request.getParameter("empNo");
        String empName = request.getParameter("empName");
        String empGender = request.getParameter("empGender");
        int empAge = Integer.parseInt(request.getParameter("empAge"));
        String empDepartment = request.getParameter("empDept");
        String empPosition = request.getParameter("empPosition");
        java.sql.Date entryDate = java.sql.Date.valueOf(request.getParameter("entryDate"));
        String empUsername = request.getParameter("empUsername");
        String empPassword = request.getParameter("empPassword");

        // 3. 强制保障：账号=工号（避免前端异常导致不一致）
        empUsername = empNo;

        // 4. 封装Employee对象
        Employee emp = new Employee();
        emp.setEmpNo(empNo);
        emp.setEmpName(empName);
        emp.setEmpGender(empGender);
        emp.setEmpAge(empAge);
        emp.setEmpDepartment(empDepartment);
        emp.setEmpPosition(empPosition);
        emp.setEmpStatus(1); // 默认在职状态
        emp.setEntryDate(entryDate);
        emp.setEmpUsername(empUsername); // 赋值账号
        emp.setEmpPassword(empPassword);
        emp.setCreateTime(new java.sql.Timestamp(new Date().getTime()));

        // 5. 调用Dao执行注册
        int result = empDao.register(emp);

        // 6. 跳转页面
        if (result > 0) {
            request.setAttribute("msg", "注册成功！登录账号：" + empUsername + "，初始密码：" + empPassword);
            request.getRequestDispatcher("/jsp/login.jsp").forward(request, response);
        } else {
            request.setAttribute("msg", "注册失败，请重试！");
            request.getRequestDispatcher("/jsp/register.jsp").forward(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 访问注册页面时，直接转发到注册页
        request.getRequestDispatcher("/jsp/register.jsp").forward(request, response);
    }
}