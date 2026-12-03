package com.sqx.modules.carOrders.dao;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.sqx.modules.carOrders.entity.CarOrders;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;


@Mapper
public interface CarOrdersDao extends BaseMapper<CarOrders> {


    IPage<CarOrders> selectCarOrdersList(Page<CarOrders> page,String carNo,String carUserName,String carUserPhone,Integer status,
                                         String serviceUserName,String serviceName,Long userId,String userName,String phone,String ordersTime,
                                         String startTime,String endTime,String search,Long channelUserId,String channelUserName,String channelPhone,
                                         Long masterUserId,String masterUserName,String masterPhone);

    IPage<Map<String,Object>> selectCarUserNameList(Page<Map<String,Object>> page,String carNo,String carUserName,String carUserPhone,
                                                    Long userId,String search,Long channelUserId);

    Integer selectCarUserNameCount(Long userId,String ordersTime,Long channelUserId);

    Double selectCarSumMoney(String ordersTime,Long channelUserId);

    List<String> selectCarNoByPhone(String phone);

}
