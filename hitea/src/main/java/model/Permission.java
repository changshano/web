package model;

/**
 * 权限实体类（对应数据库表 t_permission）
 * 用于封装权限名称与对应可访问职务的关联信息
 */
public class Permission {
    // 私有属性：与数据库表字段一一对应
    private Integer permId; // 权限主键ID（自增）
    private String permName; // 权限名称（如：员工注册、离职标注、查看赢利数据等）
    private String empPosition; // 对应可拥有该权限的员工职务（如：老板、人事部门经理、部门经理等）

    public Permission() {
    }

    public Permission(Integer permId, String permName, String empPosition) {
        this.permId = permId;
        this.permName = permName;
        this.empPosition = empPosition;
    }

    public Integer getPermId() {
        return permId;
    }

    public void setPermId(Integer permId) {
        this.permId = permId;
    }

    public String getPermName() {
        return permName;
    }

    public void setPermName(String permName) {
        this.permName = permName;
    }

    public String getEmpPosition() {
        return empPosition;
    }

    public void setEmpPosition(String empPosition) {
        this.empPosition = empPosition;
    }
}