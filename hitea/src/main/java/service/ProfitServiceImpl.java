package service;

import java.util.List;

import dao.ProfitDao;
import dao.ProfitDaoImpl;
import model.Profit;

/**
 * 赢利业务实现类
 */
public class ProfitServiceImpl implements ProfitService {

    private ProfitDao profitDao = new ProfitDaoImpl();

    @Override
    public List<Profit> findAllProfit() {
        return profitDao.findAllProfit();
    }

    @Override
    public List<Profit> findProfitByType(String type) {
        return profitDao.findProfitByType(type);
    }
}