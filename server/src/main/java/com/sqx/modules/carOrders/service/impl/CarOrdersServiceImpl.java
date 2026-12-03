package com.sqx.modules.carOrders.service.impl;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.sqx.common.utils.PageUtils;
import com.sqx.common.utils.Result;
import com.sqx.modules.carOrders.dao.CarOrdersDao;
import com.sqx.modules.carOrders.entity.CarOrders;
import com.sqx.modules.carOrders.service.CarOrdersService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Map;


@Service
public class CarOrdersServiceImpl extends ServiceImpl<CarOrdersDao, CarOrders> implements CarOrdersService {

    @Override
    public IPage<CarOrders> selectCarOrdersList(Integer page,Integer limit,String carNo,String carUserName,String carUserPhone,Integer status,
                                                String serviceUserName,String serviceName,Long userId,String userName,String phone,String ordersTime,
                                                String startTime,String endTime,String search,Long channelUserId,String channelUserName, String channelPhone,
                                                Long masterUserId,String masterUserName,String masterPhone){
        return baseMapper.selectCarOrdersList(new Page<>(page,limit), carNo, carUserName, carUserPhone, status, serviceUserName, serviceName, userId,
                userName, phone,ordersTime,startTime,endTime,search,channelUserId,channelUserName,channelPhone,masterUserId,masterUserName,masterPhone);
    }

    @Override
    public IPage<Map<String,Object>> selectCarUserNameList(Integer page,Integer limit, String carNo, String carUserName,
                                                           String carUserPhone,Long userId,String search,Long channelUserId){
        return baseMapper.selectCarUserNameList(new Page<>(page,limit), carNo, carUserName, carUserPhone,userId,search,channelUserId);
    }

    @Override
    public Integer selectCarUserNameCount(Long userId,String ordersTime,Long channelUserId){
        return baseMapper.selectCarUserNameCount(userId,ordersTime,channelUserId);
    }

    @Override
    public Double selectCarSumMoney(String ordersTime,Long channelUserId){
        return baseMapper.selectCarSumMoney(ordersTime,channelUserId);
    }

    @Override
    public List<String> selectCarNoByPhone(String phone){
        return baseMapper.selectCarNoByPhone(phone);
    }


}
