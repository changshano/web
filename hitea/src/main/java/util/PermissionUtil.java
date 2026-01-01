package util;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

/**
 * 后端权限校验工具类
 */
public class PermissionUtil {

    /**
     * 校验用户是否有指定权限
     * @param position 用户职务
     * @param permName 权限名称
     * @return 是否有权限
     */
    public static boolean checkPermission(String position, String permName) {
        // 老板拥有所有权限
        if ("老板".equals(position)) {
            return true;
        } 

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM t_permission WHERE emp_position = ? AND perm_name = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, position);
            pstmt.setString(2, permName);
            rs = pstmt.executeQuery();
            return rs.next();
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
    }
}