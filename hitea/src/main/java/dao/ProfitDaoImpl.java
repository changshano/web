package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.Profit;
import util.DBUtil;

/**
 * 赢利数据访问实现类
 */
public class ProfitDaoImpl implements ProfitDao {

    @Override
    public List<Profit> findAllProfit() {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<Profit> profitList = new ArrayList<>();
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM t_profit";
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                Profit profit = new Profit();
                profit.setProfitId(rs.getInt("profit_id"));
                profit.setProfitDate(rs.getDate("profit_date"));
                profit.setProfitAmount(rs.getBigDecimal("profit_amount"));
                profit.setProfitType(rs.getString("profit_type"));
                profit.setCreateTime(rs.getTimestamp("create_time"));
                profitList.add(profit);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return profitList;
    }

    @Override
    public List<Profit> findProfitByType(String type) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<Profit> profitList = new ArrayList<>();
        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM t_profit WHERE profit_type = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, type);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                Profit profit = new Profit();
                profit.setProfitId(rs.getInt("profit_id"));
                profit.setProfitDate(rs.getDate("profit_date"));
                profit.setProfitAmount(rs.getBigDecimal("profit_amount"));
                profit.setProfitType(rs.getString("profit_type"));
                profit.setCreateTime(rs.getTimestamp("create_time"));
                profitList.add(profit);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(conn, pstmt, rs);
        }
        return profitList;
    }
}