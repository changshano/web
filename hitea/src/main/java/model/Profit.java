package model;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 赢利数据实体类
 */
public class Profit {
    private Integer profitId;
    private Date profitDate;
    private BigDecimal profitAmount;
    private String profitType;
    private Date createTime;

    // 无参构造
    public Profit() {}

    // 全参构造
    public Profit(Integer profitId, Date profitDate, BigDecimal profitAmount, String profitType, Date createTime) {
        this.profitId = profitId;
        this.profitDate = profitDate;
        this.profitAmount = profitAmount;
        this.profitType = profitType;
        this.createTime = createTime;
    }

    // getter和setter
    public Integer getProfitId() { return profitId; }
    public void setProfitId(Integer profitId) { this.profitId = profitId; }
    public Date getProfitDate() { return profitDate; }
    public void setProfitDate(Date profitDate) { this.profitDate = profitDate; }
    public BigDecimal getProfitAmount() { return profitAmount; }
    public void setProfitAmount(BigDecimal profitAmount) { this.profitAmount = profitAmount; }
    public String getProfitType() { return profitType; }
    public void setProfitType(String profitType) { this.profitType = profitType; }
    public Date getCreateTime() { return createTime; }
    public void setCreateTime(Date createTime) { this.createTime = createTime; }
}