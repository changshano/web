package service;

import java.util.List;

import model.Employee;

/**
 * 员工业务接口
 */
public interface EmployeeService {
    // 登录
    Employee login(String username, String password);

    // 注册员工
    int register(Employee emp);

    // 修改员工状态
    int updateEmpStatus(String empNo, int status);

    // 查询所有员工
    List<Employee> findAllEmp();

    // 查询指定部门员工
    List<Employee> findEmpByDept(String dept);

    // 查询指定员工
    Employee findEmpByNo(String empNo);
}