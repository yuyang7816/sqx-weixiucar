package com.sqx.modules.carOrders.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.IService;
import com.sqx.common.utils.PageUtils;
import com.sqx.common.utils.Result;
import com.sqx.modules.banner.entity.Banner;
import com.sqx.modules.carOrders.entity.CarOrders;

import java.util.List;
import java.util.Map;

public interface CarOrdersService extends IService<CarOrders> {

    IPage<CarOrders> selectCarOrdersList(Integer page, Integer limit, String carNo, String carUserName, String carUserPhone, Integer status,
                                         String serviceUserName, String serviceName, Long userId, String userName, String phone,String ordersTime,
                                         String startTime,String endTime,String search,Long channelUserId,String channelUserName,String channelPhone,
                                         Long masterUserId,String masterUserName,String masterPhone);

    IPage<Map<String,Object>> selectCarUserNameList(Integer page, Integer limit, String carNo, String carUserName, String carUserPhone,
                                                    Long userId,String search,Long channelUserId);

    Integer selectCarUserNameCount(Long userId,String ordersTime,Long channelUserId);

    Double selectCarSumMoney(String ordersTime,Long channelUserId);

    List<String> selectCarNoByPhone(String phone);

}
