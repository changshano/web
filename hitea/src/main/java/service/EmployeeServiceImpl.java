package service;

import java.util.List;

import dao.EmployeeDao;
import dao.EmployeeDaoImpl;
import model.Employee;

/**
 * 员工业务实现类
 */
public class EmployeeServiceImpl implements EmployeeService {

    private EmployeeDao empDao = new EmployeeDaoImpl();

    @Override
    public Employee login(String username, String password) {
        return empDao.login(username, password);
    }

    @Override
    public int register(Employee emp) {
        return empDao.register(emp);
    }

    @Override
    public int updateEmpStatus(String empNo, int status) {
        return empDao.updateEmpStatus(empNo, status);
    }

    @Override
    public List<Employee> findAllEmp() {
        return empDao.findAllEmp();
    }

    @Override
    public List<Employee> findEmpByDept(String dept) {
        return empDao.findEmpByDept(dept);
    }

    @Override
    public Employee findEmpByNo(String empNo) {
        return empDao.findEmpByNo(empNo);
    }
}