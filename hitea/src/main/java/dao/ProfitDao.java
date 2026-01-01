package dao;

import java.util.List;

import model.Profit;

/**
 * 赢利数据访问接口
 */
public interface ProfitDao {
    // 查询所有赢利数据
    List<Profit> findAllProfit();

    // 查询指定类型（日/月）赢利数据
    List<Profit> findProfitByType(String type);
}