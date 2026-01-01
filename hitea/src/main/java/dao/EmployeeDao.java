package dao;

import java.util.List;

import model.Employee;

/**
 * 员工数据访问接口
 */
public interface EmployeeDao {
    // 登录校验
    Employee login(String username, String password);

    // 注册员工
    int register(Employee emp);

    // 修改员工状态（离职标注）
    int updateEmpStatus(String empNo, int status);

    // 查询所有员工
    List<Employee> findAllEmp();

    // 查询指定部门员工
    List<Employee> findEmpByDept(String dept);

    // 查询指定员工
    Employee findEmpByNo(String empNo);
    
    // 工号修改员工密码
    int updateEmpPassword(String empNo, String newPassword);
}