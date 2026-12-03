package com.sqx.modules.app.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.math.BigDecimal;

@Data
@AllArgsConstructor
@NoArgsConstructor
@TableName("user_money")
@ApiModel("用户钱包")
public class UserMoney implements Serializable {
    /**
     * 主键id
     */
    @ApiModelProperty("主键id")
    @TableId(type = IdType.AUTO)
    private Long id;

    /**
     * 钱包金额
     */
    @ApiModelProperty("股东待结算收益")
    private BigDecimal money;

    @ApiModelProperty("股东总收益")
    private BigDecimal sumMoney;

    @ApiModelProperty("股东已结算收益")
    private BigDecimal cashMoney;

    @ApiModelProperty("用户钱包")
    private BigDecimal userMoneys;

    @ApiModelProperty("渠道待结算收益")
    private BigDecimal channelMoney;

    @ApiModelProperty("渠道总收益")
    private BigDecimal channelSumMoney;

    @ApiModelProperty("渠道已结算收益")
    private BigDecimal channelCashMoney;

    /**
     * 用户id
     */
    @ApiModelProperty("用户id")
    @TableField("user_id")
    private Long userId;

}
