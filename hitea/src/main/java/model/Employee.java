package model;

import java.util.Date;

/**
 * 员工实体类
 */
public class Employee {
    private Integer empId;
    private String empNo;
    private String empName;
    private String empGender;
    private Integer empAge;
    private String empDepartment;
    private String empPosition;
    private Integer empStatus;
    private Date entryDate;
    private String empUsername;
    private String empPassword;
    private Date createTime;

    // 无参构造
    public Employee() {}

    // 全参构造
    public Employee(Integer empId, String empNo, String empName, String empGender, Integer empAge,
                    String empDepartment, String empPosition, Integer empStatus, Date entryDate,
                    String empUsername, String empPassword, Date createTime) {
        this.empId = empId;
        this.empNo = empNo;
        this.empName = empName;
        this.empGender = empGender;
        this.empAge = empAge;
        this.empDepartment = empDepartment;
        this.empPosition = empPosition;
        this.empStatus = empStatus;
        this.entryDate = entryDate;
        this.empUsername = empUsername;
        this.empPassword = empPassword;
        this.createTime = createTime;
    }

    // getter和setter
    public Integer getEmpId() { return empId; }
    public void setEmpId(Integer empId) { this.empId = empId; }
    public String getEmpNo() { return empNo; }
    public void setEmpNo(String empNo) { this.empNo = empNo; }
    public String getEmpName() { return empName; }
    public void setEmpName(String empName) { this.empName = empName; }
    public String getEmpGender() { return empGender; }
    public void setEmpGender(String empGender) { this.empGender = empGender; }
    public Integer getEmpAge() { return empAge; }
    public void setEmpAge(Integer empAge) { this.empAge = empAge; }
    public String getEmpDepartment() { return empDepartment; }
    public void setEmpDepartment(String empDepartment) { this.empDepartment = empDepartment; }
    public String getEmpPosition() { return empPosition; }
    public void setEmpPosition(String empPosition) { this.empPosition = empPosition; }
    public Integer getEmpStatus() { return empStatus; }
    public void setEmpStatus(Integer empStatus) { this.empStatus = empStatus; }
    public Date getEntryDate() { return entryDate; }
    public void setEntryDate(Date entryDate) { this.entryDate = entryDate; }
    public String getEmpUsername() { return empUsername; }
    public void setEmpUsername(String empUsername) { this.empUsername = empUsername; }
    public String getEmpPassword() { return empPassword; }
    public void setEmpPassword(String empPassword) { this.empPassword = empPassword; }
    public Date getCreateTime() { return createTime; }
    public void setCreateTime(Date createTime) { this.createTime = createTime; }
}