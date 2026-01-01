package util;

import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.List;

import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.ss.usermodel.WorkbookFactory;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Cell;
import model.Employee;

/**
 * Excel导入导出工具类（优化后：增加空集合判断，增强健壮性）
 */
public class ExcelUtil {

    /**
     * 导出员工信息到Excel
     * @param empList 员工列表（允许为null，自动转为空集合）
     * @param os 输出流
     */
    public static void exportEmpExcel(List<Employee> empList, OutputStream os) {
        // 关键优化1：处理empList为null的情况，避免空指针异常
        List<Employee> targetEmpList = empList == null ? new ArrayList<>() : empList;
        
        // 创建工作簿
        Workbook workbook = new XSSFWorkbook();
        Sheet sheet = workbook.createSheet("员工信息表");

        // 创建表头
        Row headerRow = sheet.createRow(0);
        String[] headers = {"工号", "姓名", "性别", "年龄", "部门", "职务", "在职状态", "入职日期", "账号"};
        for (int i = 0; i < headers.length; i++) {
            Cell cell = headerRow.createCell(i);
            cell.setCellValue(headers[i]);
        }

        // 填充数据（仅当列表有数据时才循环）
        int rowNum = 1;
        for (Employee emp : targetEmpList) {
            Row row = sheet.createRow(rowNum++);
            row.createCell(0).setCellValue(emp.getEmpNo() == null ? "" : emp.getEmpNo());
            row.createCell(1).setCellValue(emp.getEmpName() == null ? "" : emp.getEmpName());
            row.createCell(2).setCellValue(emp.getEmpGender() == null ? "" : emp.getEmpGender());
            row.createCell(3).setCellValue(emp.getEmpAge());
            row.createCell(4).setCellValue(emp.getEmpDepartment() == null ? "" : emp.getEmpDepartment());
            row.createCell(5).setCellValue(emp.getEmpPosition() == null ? "" : emp.getEmpPosition());
            row.createCell(6).setCellValue(emp.getEmpStatus() == 1 ? "在职" : "离职");
            // 关键优化2：处理日期为null的情况，避免空指针
            row.createCell(7).setCellValue(emp.getEntryDate() == null ? "" : emp.getEntryDate().toString());
            row.createCell(8).setCellValue(emp.getEmpUsername() == null ? "" : emp.getEmpUsername());
        }

        // 写入输出流（优化异常处理，确保资源关闭）
        try {
            if (os != null) {
                workbook.write(os);
                os.flush(); // 强制刷新输出流，确保数据写入
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            // 关键优化3：finally块中关闭资源，防止内存泄漏
            try {
                workbook.close();
                if (os != null) {
                    os.close();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    /**
     * 从Excel导入员工信息
     * @param is 输入流
     * @return 员工列表
     */
    public static List<Employee> importEmpExcel(InputStream is) {
        List<Employee> empList = new ArrayList<>();
        try {
            Workbook workbook = WorkbookFactory.create(is);
            Sheet sheet = workbook.getSheetAt(0);

            // 跳过表头，从第二行开始读取
            for (int i = 1; i <= sheet.getLastRowNum(); i++) {
                Row row = sheet.getRow(i);
                if (row == null) continue;

                Employee emp = new Employee();
                emp.setEmpNo(getCellValue(row.getCell(0)));
                emp.setEmpName(getCellValue(row.getCell(1)));
                emp.setEmpGender(getCellValue(row.getCell(2)));
                // 优化：处理数字转换异常
                try {
                    emp.setEmpAge(Integer.parseInt(getCellValue(row.getCell(3))));
                } catch (NumberFormatException e) {
                    emp.setEmpAge(0); // 异常时赋值默认值
                }
                emp.setEmpDepartment(getCellValue(row.getCell(4)));
                emp.setEmpPosition(getCellValue(row.getCell(5)));
                emp.setEmpStatus("在职".equals(getCellValue(row.getCell(6))) ? 1 : 0);
                // 优化：处理日期格式异常
                try {
                    emp.setEntryDate(java.sql.Date.valueOf(getCellValue(row.getCell(7))));
                } catch (IllegalArgumentException e) {
                    emp.setEntryDate(null); // 异常时赋值null
                }
                emp.setEmpUsername(getCellValue(row.getCell(8)));
                emp.setEmpPassword("123456"); // 初始密码

                empList.add(emp);
            }
            workbook.close();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (is != null) {
                    is.close();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return empList;
    }

    // 获取单元格值（统一转为字符串）
    private static String getCellValue(Cell cell) {
        if (cell == null) return "";
        switch (cell.getCellType()) {
            case STRING:
                return cell.getStringCellValue().trim(); // 优化：去除首尾空格
            case NUMERIC:
                return String.valueOf((int) cell.getNumericCellValue());
            case BOOLEAN:
                return String.valueOf(cell.getBooleanCellValue());
            default:
                return "";
        }
    }
}