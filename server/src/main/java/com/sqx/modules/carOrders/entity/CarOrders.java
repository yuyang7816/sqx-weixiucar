package com.sqx.modules.carOrders.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.List;

/**
 * @description car_orders
 * @author fang
 * @date 2025-07-29
 */
@Data
public class CarOrders implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    /**
     * 车辆维修订单
     */
    private Long carOrdersId;

    /**
     * 服务id
     */
    private String serviceId;

    /**
     * 服务名称
     */
    private String serviceName;

    /**
     * 客户名称
     */
    private String carUserName;

    /**
     * 客户电话
     */
    private String carUserPhone;

    /**
     * 车牌号
     */
    private String carNo;

    /**
     * 车辆品牌
     */
    private String carBrand;

    /**
     * 车辆型号
     */
    private String carModel;

    /**
     * 服务技师名称
     */
    private String serviceUserName;

    /**
     * 维修前图片
     */
    private String serviceStartImg;

    /**
     * 微信后图片
     */
    private String serviceEndImg;

    /**
     * 维修价格
     */
    private BigDecimal money;

    /**
     * 状态 1服务中 2已完成
     */
    private Integer status;

    /**
     * 服务用户id
     */
    private Long userId;

    /**
     * 创建时间
     */
    private String createTime;

    /**
     * 完成时间
     */
    private String accomplishTime;

    /**
     * 渠道用户id
     */
    private Long channelUserId;

    /**
     * 师傅id
     */
    private Long masterUserId;

    @TableField(exist = false)
    private String userName;

    @TableField(exist = false)
    private String phone;

    @TableField(exist = false)
    private String channelUserName;

    @TableField(exist = false)
    private String channelPhone;

    @TableField(exist = false)
    private String masterUserName;

    @TableField(exist = false)
    private String masterPhone;


    @TableField(exist = false)
    private List<CarOrdersDetails> carOrdersDetailsList;

    public CarOrders() {}
}
