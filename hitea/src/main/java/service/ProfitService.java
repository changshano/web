package service;

import java.util.List;

import model.Profit;

/**
 * 赢利业务接口
 */
public interface ProfitService {
    // 查询所有赢利数据
    List<Profit> findAllProfit();

    // 查询指定类型赢利数据
    List<Profit> findProfitByType(String type);
}