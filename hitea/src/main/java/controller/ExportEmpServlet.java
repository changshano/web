package controller;

import java.io.IOException;
import java.io.OutputStream;
import java.net.URLEncoder;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import dao.EmployeeDaoImpl;
import model.Employee;

/**
 * 员工信息导出Servlet：区分老板（导出全部）和部门经理（导出本部门）
 */
public class ExportEmpServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EmployeeDaoImpl empDao = new EmployeeDaoImpl();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");

        // 1. 获取当前登录用户信息，判断角色
        HttpSession session = request.getSession();
        Employee loginEmp = (Employee) session.getAttribute("loginEmp");
        if (loginEmp == null) {
            // 未登录，跳转登录页
            response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
            return;
        }

        List<Employee> empList = null;
        String fileName = "";
        String position = loginEmp.getEmpPosition();
        String dept = loginEmp.getEmpDepartment();

        // 2. 分角色查询员工列表
        if ("老板".equals(position)) {
            // 老板：查询全部员工（包含自己）
            empList = empDao.findAllEmp();
            fileName = "全部员工信息.xlsx";
        } else if ("人事部门经理".equals(position) || "部门经理".equals(position)) {
            // 部门经理：仅查询本部门员工（原有逻辑不变）
            empList = empDao.findEmpByDept(dept);
            fileName = dept + "员工信息.xlsx";
        } else {
            // 普通员工：无导出权限，提示并返回
            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().write("<script>alert('无员工信息导出权限！');window.history.back();</script>");
            return;
        }

        // 3. 设置响应头，解决文件名中文乱码
        fileName = URLEncoder.encode(fileName, "UTF-8");
        response.setHeader("Content-Disposition", "attachment;filename=" + fileName);

        // 4. 创建Excel并写入数据（原有逻辑不变，复用即可）
        Workbook workbook = new XSSFWorkbook();
        Sheet sheet = workbook.createSheet("员工信息表");

        // 创建表头
        Row headerRow = sheet.createRow(0);
        String[] headers = {"工号", "姓名", "性别", "年龄", "所属部门", "职务", "在职状态", "入职日期", "登录账号"};
        for (int i = 0; i < headers.length; i++) {
            Cell cell = headerRow.createCell(i);
            cell.setCellValue(headers[i]);
            // 自动调整列宽
            sheet.autoSizeColumn(i);
        }

        // 写入员工数据
        if (empList != null && !empList.isEmpty()) {
            for (int i = 0; i < empList.size(); i++) {
                Employee emp = empList.get(i);
                Row dataRow = sheet.createRow(i + 1);
                // 按顺序写入数据
                dataRow.createCell(0).setCellValue(emp.getEmpNo());
                dataRow.createCell(1).setCellValue(emp.getEmpName());
                dataRow.createCell(2).setCellValue(emp.getEmpGender());
                dataRow.createCell(3).setCellValue(emp.getEmpAge());
                dataRow.createCell(4).setCellValue(emp.getEmpDepartment());
                dataRow.createCell(5).setCellValue(emp.getEmpPosition());
                dataRow.createCell(6).setCellValue(emp.getEmpStatus() == 1 ? "在职" : "离职");
                dataRow.createCell(7).setCellValue(emp.getEntryDate() != null ? emp.getEntryDate().toString() : "");
                dataRow.createCell(8).setCellValue(emp.getEmpUsername());
            }
        }

        // 5. 输出Excel文件
        OutputStream os = response.getOutputStream();
        workbook.write(os);
        // 关闭资源
        os.close();
        workbook.close();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}