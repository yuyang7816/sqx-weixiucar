package com.sqx.modules.carOrders.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;

/**
 * @description car_orders_details
 * @author fang
 * @date 2025-08-06
 */
@Data
public class CarOrdersDetails implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    /**
     * 订单详情id
     */
    private Long carOrdersDetailsId;

    /**
     * 订单id
     */
    private Long carOrdersId;

    /**
     * 材料图片
     */
    private String materialImg;

    /**
     * 材料名称
     */
    private String materialName;

    /**
     * 材料费
     */
    private BigDecimal materialMoney;

    /**
     * 工时费
     */
    private BigDecimal wageMoney;

    /**
     * 维修视频
     */
    private String videoUrl;

    /**
     * 创建时间
     */
    private String createTime;

    public CarOrdersDetails() {}
}
