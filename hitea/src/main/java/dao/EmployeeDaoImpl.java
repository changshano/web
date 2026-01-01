package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.Employee;
import util.DBUtil;

/**
 * 员工数据访问实现类
 */
public class EmployeeDaoImpl implements EmployeeDao {

    @Override
    public Employee login(String username, String password) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM t_employee WHERE emp_username = ? AND emp_password = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            pstmt.setString(2, password);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                Employee emp = new Employee();
                emp.setEmpId(rs.getInt("emp_id"));
                emp.setEmpNo(rs.getString("emp_no"));
                emp.setEmpName(rs.getString("emp_name"));
                emp.setEmpGender(rs.getString("emp_gender"));
                emp.setEmpAge(rs.getInt("emp_age"));
                emp.setEmpDepartment(rs.getString("emp_department"));
                emp.setEmpPosition(rs.getString("emp_position"));
                emp.setEmpStatus(rs.getInt("emp_status"));
                emp.setEntryDate(rs.getDate("entry_date"));
                emp.setEmpUsername(rs.getString("emp_username"));
                emp.setEmpPassword(rs.getString("emp_password"));
                emp.setCreateTime(rs.getTimestamp("create_time"));
                return emp;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return null;
    }

    @Override
    public int register(Employee emp) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO t_employee (emp_no, emp_name, emp_gender, emp_age, emp_department, emp_position, emp_status, entry_date, emp_username, emp_password) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, emp.getEmpNo());
            pstmt.setString(2, emp.getEmpName());
            pstmt.setString(3, emp.getEmpGender());
            pstmt.setInt(4, emp.getEmpAge());
            pstmt.setString(5, emp.getEmpDepartment());
            pstmt.setString(6, emp.getEmpPosition());
            pstmt.setInt(7, emp.getEmpStatus());
            pstmt.setDate(8, new java.sql.Date(emp.getEntryDate().getTime()));
            pstmt.setString(9, emp.getEmpUsername());
            pstmt.setString(10, emp.getEmpPassword());
            return pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt);
        }
        return 0;
    }

    @Override
    public int updateEmpStatus(String empNo, int status) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            String sql = "UPDATE t_employee SET emp_status = ? WHERE emp_no = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, status);
            pstmt.setString(2, empNo);
            return pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt);
        }
        return 0;
    }

    @Override
    public List<Employee> findAllEmp() {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<Employee> empList = new ArrayList<>();
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM t_employee";
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                Employee emp = new Employee();
                emp.setEmpId(rs.getInt("emp_id"));
                emp.setEmpNo(rs.getString("emp_no"));
                emp.setEmpName(rs.getString("emp_name"));
                emp.setEmpGender(rs.getString("emp_gender"));
                emp.setEmpAge(rs.getInt("emp_age"));
                emp.setEmpDepartment(rs.getString("emp_department"));
                emp.setEmpPosition(rs.getString("emp_position"));
                emp.setEmpStatus(rs.getInt("emp_status"));
                emp.setEntryDate(rs.getDate("entry_date"));
                emp.setEmpUsername(rs.getString("emp_username"));
                emp.setEmpPassword(rs.getString("emp_password"));
                emp.setCreateTime(rs.getTimestamp("create_time"));
                empList.add(emp);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return empList;
    }

    @Override
    public List<Employee> findEmpByDept(String dept) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<Employee> empList = new ArrayList<>();
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM t_employee WHERE emp_department = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, dept);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                Employee emp = new Employee();
                emp.setEmpId(rs.getInt("emp_id"));
                emp.setEmpNo(rs.getString("emp_no"));
                emp.setEmpName(rs.getString("emp_name"));
                emp.setEmpGender(rs.getString("emp_gender"));
                emp.setEmpAge(rs.getInt("emp_age"));
                emp.setEmpDepartment(rs.getString("emp_department"));
                emp.setEmpPosition(rs.getString("emp_position"));
                emp.setEmpStatus(rs.getInt("emp_status"));
                emp.setEntryDate(rs.getDate("entry_date"));
                emp.setEmpUsername(rs.getString("emp_username"));
                emp.setEmpPassword(rs.getString("emp_password"));
                emp.setCreateTime(rs.getTimestamp("create_time"));
                empList.add(emp);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return empList;
    }

    @Override
    public Employee findEmpByNo(String empNo) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM t_employee WHERE emp_no = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, empNo);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                Employee emp = new Employee();
                emp.setEmpId(rs.getInt("emp_id"));
                emp.setEmpNo(rs.getString("emp_no"));
                emp.setEmpName(rs.getString("emp_name"));
                emp.setEmpGender(rs.getString("emp_gender"));
                emp.setEmpAge(rs.getInt("emp_age"));
                emp.setEmpDepartment(rs.getString("emp_department"));
                emp.setEmpPosition(rs.getString("emp_position"));
                emp.setEmpStatus(rs.getInt("emp_status"));
                emp.setEntryDate(rs.getDate("entry_date"));
                emp.setEmpUsername(rs.getString("emp_username"));
                emp.setEmpPassword(rs.getString("emp_password"));
                emp.setCreateTime(rs.getTimestamp("create_time"));
                return emp;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return null;
    }

    public String getMaxEmpNo() {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            // 获取数据库连接
            conn = DBUtil.getConnection();
            // 查询最大工号（字符串排序，确保正确获取最大值）
            String sql = "SELECT MAX(emp_no) AS max_no FROM t_employee";
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();
            
            if (rs.next()) {
                String maxNo = rs.getString("max_no");
                // 若数据库中无员工记录，默认返回初始工号000001
                if (maxNo == null || maxNo.trim().isEmpty()) {
                    return "000001";
                }
                // 将现有最大工号转为整数，递增1
                int newEmpNo = Integer.parseInt(maxNo) + 1;
                // 格式化为6位字符串，不足6位左侧补零
                return String.format("%06d", newEmpNo);
            }
        } catch (SQLException e) {
            // 异常打印，不影响原有功能
            e.printStackTrace();
        } finally {
            // 关闭数据库连接资源，与原有代码保持一致
            DBUtil.close(conn, pstmt, rs);
        }
        // 异常情况下默认返回初始工号000001
        return "000001";
    }
    
    // 保留原有通过工号更新密码的方法（兼容可能的其他业务场景）
    public int updateEmpPassword(String empNo, String newPassword) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            // 更新密码SQL
            String sql = "UPDATE t_employee SET emp_password = ? WHERE emp_no = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, newPassword);
            pstmt.setString(2, empNo);
            // 执行更新并返回受影响行数
            return pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            // 关闭数据库资源
            DBUtil.close(conn, pstmt);
        }
        return 0;
    }

    // 新增：通过登录账号查询员工信息（支撑密码修改前的用户校验）
    public Employee findEmpByUsername(String empUsername) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            // 按账号精准查询（账号唯一，比工号更可靠）
            String sql = "SELECT * FROM t_employee WHERE emp_username = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, empUsername);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                Employee emp = new Employee();
                emp.setEmpId(rs.getInt("emp_id"));
                emp.setEmpNo(rs.getString("emp_no"));
                emp.setEmpName(rs.getString("emp_name"));
                emp.setEmpGender(rs.getString("emp_gender"));
                emp.setEmpAge(rs.getInt("emp_age"));
                emp.setEmpDepartment(rs.getString("emp_department"));
                emp.setEmpPosition(rs.getString("emp_position"));
                emp.setEmpStatus(rs.getInt("emp_status"));
                emp.setEntryDate(rs.getDate("entry_date"));
                emp.setEmpUsername(rs.getString("emp_username"));
                emp.setEmpPassword(rs.getString("emp_password"));
                emp.setCreateTime(rs.getTimestamp("create_time"));
                return emp;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return null;
    }

    // 新增：通过登录账号更新密码（核心修改，适配密码修改业务逻辑）
    public int updateEmpPasswordByUsername(String empUsername, String newPassword) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            // 按账号更新密码（精准定位当前登录用户）
            String sql = "UPDATE t_employee SET emp_password = ? WHERE emp_username = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, newPassword);
            pstmt.setString(2, empUsername);
            // 执行更新并返回受影响行数
            return pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            // 关闭数据库资源，与原有代码风格保持一致
            DBUtil.close(conn, pstmt);
        }
        return 0;
    }
}