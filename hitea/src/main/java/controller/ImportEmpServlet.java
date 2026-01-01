package controller;

import java.io.IOException;

import java.io.InputStream;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import model.Employee;
import service.EmployeeService;
import service.EmployeeServiceImpl;
import util.ExcelUtil;
import util.PermissionUtil;

/**
 * 员工信息导入控制器
 */
public class ImportEmpServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EmployeeService empService = new EmployeeServiceImpl();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 权限校验
        HttpSession session = request.getSession();
        Employee loginEmp = (Employee) session.getAttribute("loginEmp");
        if (loginEmp == null || !PermissionUtil.checkPermission(loginEmp.getEmpPosition(), "数据导入导出")) {
            request.setAttribute("msg", "无导入权限！");
            request.getRequestDispatcher("/jsp/emp_manage.jsp").forward(request, response);
            return;
        }

        // 获取上传文件
        Part part = request.getPart("excelFile");
        InputStream is = part.getInputStream();

        // 导入Excel数据
        List<Employee> empList = ExcelUtil.importEmpExcel(is);

        // 批量插入
        int successCount = 0;
        for (Employee emp : empList) {
            if (empService.register(emp) > 0) {
                successCount++;
            }
        }

        // 结果提示
        request.setAttribute("msg", "导入完成！成功导入：" + successCount + "条，失败：" + (empList.size() - successCount) + "条");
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