package com.sqx.modules.carOrders.controller;


import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.sqx.common.utils.DateUtils;
import com.sqx.common.utils.Result;
import com.sqx.modules.app.annotation.Login;
import com.sqx.modules.app.dao.UserDao;
import com.sqx.modules.app.dao.UserMoneyDetailsDao;
import com.sqx.modules.app.entity.UserEntity;
import com.sqx.modules.app.entity.UserMoney;
import com.sqx.modules.app.entity.UserMoneyDetails;
import com.sqx.modules.app.service.UserMoneyService;
import com.sqx.modules.app.service.UserService;
import com.sqx.modules.banner.entity.Banner;
import com.sqx.modules.banner.service.BannerService;
import com.sqx.modules.carOrders.entity.CarOrders;
import com.sqx.modules.carOrders.entity.CarOrdersDetails;
import com.sqx.modules.carOrders.service.CarOrdersDetailsService;
import com.sqx.modules.carOrders.service.CarOrdersService;
import com.sqx.modules.common.service.CommonInfoService;
import com.sqx.modules.utils.HttpClientUtil;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.util.*;
import java.util.concurrent.locks.ReentrantReadWriteLock;


@Slf4j
@RestController
@Api(value = "管理端-维修订单", tags = {"管理端-维修订单"})
@RequestMapping(value = "/carOrders")
public class CarOrdersController {

    @Autowired
    private CarOrdersService carOrdersService;
    @Autowired
    private UserMoneyService userMoneyService;
    @Autowired
    private UserDao userDao;
    @Autowired
    private UserMoneyDetailsDao userMoneyDetailsDao;
    @Autowired
    private CarOrdersDetailsService carOrdersDetailsService;
    @Autowired
    private UserService userService;
    private ReentrantReadWriteLock reentrantReadWriteLock=new ReentrantReadWriteLock(true);


    @PostMapping("/insertCarOrders")
    @ApiOperation("添加维修订单")
    public Result insertCarOrders(@RequestBody CarOrders carOrders){
        reentrantReadWriteLock.writeLock().lock();
        try {
            carOrders.setStatus(1);
            carOrders.setCreateTime(DateUtils.format(new Date()));
            carOrdersService.save(carOrders);
            UserEntity user=new UserEntity();
            user.setPhone(carOrders.getCarUserPhone());
            user.setPassword(carOrders.getCarUserPhone().substring(carOrders.getCarUserPhone().length()-6));
            user.setRoleType("1");
            userService.insertUser(user);
            return Result.success();
        }catch (Exception e){
            e.printStackTrace();
            log.error("管理端添加订单异常："+e.getMessage(),e);
        }finally {
            reentrantReadWriteLock.writeLock().unlock();
        }
        return Result.error("系统繁忙，请稍后再试");
    }

    @PostMapping("/insertCarOrdersDetails")
    @ApiOperation("添加维修详情")
    public Result insertCarOrdersDetails(@RequestBody CarOrdersDetails carOrdersDetails){
        carOrdersDetails.setCreateTime(DateUtils.format(new Date()));
        carOrdersDetailsService.save(carOrdersDetails);
        return Result.success();
    }

    @PostMapping("/updateCarOrdersDetails")
    @ApiOperation("修改维修详情")
    public Result updateCarOrdersDetails(@RequestBody CarOrdersDetails carOrdersDetails){
        carOrdersDetailsService.updateById(carOrdersDetails);
        return Result.success();
    }

    @PostMapping("/deleteCarOrdersDetails")
    @ApiOperation("删除维修详情")
    public Result deleteCarOrdersDetails(Long carOrdersDetailsId){
        carOrdersDetailsService.removeById(carOrdersDetailsId);
        return Result.success();
    }

    @PostMapping("/updateCarOrders")
    @ApiOperation("修改维修订单")
    public Result updateCarOrders(@RequestBody CarOrders carOrders){
        carOrdersService.updateById(carOrders);
        return Result.success();
    }

    @PostMapping("/deleteCarOrders")
    @ApiOperation("删除维修订单")
    public Result deleteCarOrders(Long carOrdersId){
        carOrdersService.removeById(carOrdersId);
        carOrdersDetailsService.remove(new QueryWrapper<CarOrdersDetails>().eq("car_orders_id",carOrdersId));
        return Result.success();
    }

    @GetMapping("/selectCarOrdersById")
    @ApiOperation("查询维修订单详情")
    public Result selectCarOrdersById(Long carOrdersId){
        CarOrders carOrders = carOrdersService.getById(carOrdersId);
        List<CarOrdersDetails> carOrdersDetailsList = carOrdersDetailsService.list(new QueryWrapper<CarOrdersDetails>().eq("car_orders_id", carOrdersId));
        carOrders.setCarOrdersDetailsList(carOrdersDetailsList);
        return Result.success().put("data",carOrders);
    }

    @GetMapping("/selectCarOrdersList")
    @ApiOperation("查询维修订单列表")
    public Result selectCarOrdersList(Integer page, Integer limit, String carNo, String carUserName, String carUserPhone, Integer status,
                                      String serviceUserName, String serviceName, Long userId, String userName, String phone,String ordersTime,
                                      String startTime,String endTime,String search,Long channelUserId,String channelUserName,String channelPhone,
                                      Long masterUserId,String masterUserName,String masterPhone){
        IPage<CarOrders> carOrdersIPage = carOrdersService.selectCarOrdersList(page, limit, carNo, carUserName, carUserPhone, status,
                serviceUserName, serviceName, userId, userName, phone,ordersTime,startTime,endTime,search,channelUserId,channelUserName,channelPhone,
                masterUserId,masterUserName,masterPhone);
        return Result.success().put("data",carOrdersIPage);
    }

    @PostMapping("/accomplishCarOrders")
    @ApiOperation("完成订单")
    public Result accomplishCarOrders(Long carOrdersId,String serviceEndImg){
        reentrantReadWriteLock.writeLock().lock();
        try {
            CarOrders carOrders = carOrdersService.getById(carOrdersId);
            if(carOrders.getStatus()==2){
                return Result.error("订单已完成！");
            }
            carOrders.setServiceEndImg(serviceEndImg);
            carOrders.setAccomplishTime(DateUtils.format(new Date()));
            carOrders.setStatus(2);
            carOrdersService.updateById(carOrders);

            BigDecimal channelMoney=BigDecimal.ZERO;
            //查询是否有渠道
            if(carOrders.getChannelUserId()!=null){
                UserEntity user = userService.selectUserById(carOrders.getChannelUserId());
                channelMoney = user.getChannelRate().multiply(carOrders.getMoney());
                userMoneyService.updateChannelMoney(1,user.getUserId(),channelMoney.doubleValue());
                userMoneyService.updateChannelSumMoney(1,user.getUserId(),channelMoney.doubleValue());
                UserMoneyDetails userMoneyDetails=new UserMoneyDetails();
                userMoneyDetails.setMoney(channelMoney);
                userMoneyDetails.setUserId(user.getUserId());
                userMoneyDetails.setContent("奖励金额："+channelMoney);
                userMoneyDetails.setTitle("订单渠道奖励："+carOrders.getServiceName()+"-"+carOrders.getCarNo());
                userMoneyDetails.setType(1);
                userMoneyDetails.setClassify(3);
                userMoneyDetails.setCreateTime(carOrders.getCreateTime());
                userMoneyDetailsDao.insert(userMoneyDetails);
            }
            BigDecimal carMoney = carOrders.getMoney().subtract(channelMoney);
            List<UserEntity> userEntityList = userDao.selectUserListByRoleType(3);
            for (UserEntity user:userEntityList){
                BigDecimal money = user.getRate().multiply(carMoney);
                userMoneyService.updateMoney(1,user.getUserId(),money.doubleValue());
                userMoneyService.updateSumMoney(1,user.getUserId(),money.doubleValue());
                UserMoneyDetails userMoneyDetails=new UserMoneyDetails();
                userMoneyDetails.setMoney(money);
                userMoneyDetails.setUserId(user.getUserId());
                userMoneyDetails.setContent("分红金额："+money);
                userMoneyDetails.setTitle("订单分红："+carOrders.getServiceName()+"-"+carOrders.getCarNo());
                userMoneyDetails.setType(1);
                userMoneyDetails.setClassify(1);
                userMoneyDetails.setCreateTime(carOrders.getCreateTime());
                userMoneyDetailsDao.insert(userMoneyDetails);
            }
            return Result.success();
        }catch (Exception e){
            e.printStackTrace();
            log.error("完成订单报错："+e.getMessage(),e);
        }finally {
            reentrantReadWriteLock.writeLock().unlock();
        }
        return Result.error("系统繁忙，请稍后再试");
    }

    @GetMapping("/selectCarUserNameList")
    @ApiOperation("查询维修客户列表")
    public Result selectCarUserNameList(Integer page,Integer limit,String carNo,String carUserName,String carUserPhone,
                                        Long userId,String search,Long channelUserId){
        return Result.success().put("data",carOrdersService.selectCarUserNameList(page, limit, carNo, carUserName,
                carUserPhone,userId,search,channelUserId));
    }


    @GetMapping("/selectCarOrdersCount")
    @ApiOperation("维修统计")
    public Result selectCarOrdersCount(Long userId){
        String dateTime = DateUtils.format(new Date(), DateUtils.DATE_PATTERN);
        //今日服务数
        int serviceNowCount = carOrdersService.count(new QueryWrapper<CarOrders>().eq("user_id", userId)
                .like("create_time",dateTime));
        //总服务数
        int serviceCount = carOrdersService.count(new QueryWrapper<CarOrders>().eq("user_id", userId));
        //今日客户数
        Integer userNowCount = carOrdersService.selectCarUserNameCount(userId, dateTime,null);
        //总客户数
        Integer userCount = carOrdersService.selectCarUserNameCount(userId, null,null);

        Map<String,Integer> result=new HashMap<>();
        result.put("serviceNowCount",serviceNowCount);
        result.put("serviceCount",serviceCount);
        result.put("userNowCount",userNowCount);
        result.put("userCount",userCount);
        return Result.success().put("data",result);
    }


    @GetMapping("/selectCarOrdersShareholderCount")
    @ApiOperation("股东统计")
    public Result selectCarOrdersShareholderCount( Long userId){
        String dateTime = DateUtils.format(new Date(), DateUtils.DATE_PATTERN);
        //总收益
        Double sumMoney = carOrdersService.selectCarSumMoney(null,null);
        //总订单数
        int serviceCount = carOrdersService.count();
        //总客户数
        Integer userCount = carOrdersService.selectCarUserNameCount(null, null,null);

        //订单数据
        //订单收入
        Double ordersMoney= sumMoney;
        //总订单数
        int ordersCount= serviceCount;
        //今日收入
        Double ordersNowMoney = carOrdersService.selectCarSumMoney(dateTime,null);
        //今日订单数
        int ordersNowCount = carOrdersService.count(new QueryWrapper<CarOrders>().like("create_time", dateTime));

        //订单管理
        //全部 ordersCount
        //进行中
        int ordersCount1 = carOrdersService.count(new QueryWrapper<CarOrders>().eq("status",1));
        //已完成
        int ordersCount2 = carOrdersService.count(new QueryWrapper<CarOrders>().eq("status",2));

        //收益管理
        UserMoney userMoney = userMoneyService.selectUserMoneyByUserId(userId);

        Map<String,Object> result=new HashMap<>();
        result.put("sumMoney",sumMoney);
        result.put("serviceCount",serviceCount);
        result.put("userCount",userCount);
        result.put("ordersMoney",ordersMoney);
        result.put("ordersCount",ordersCount);
        result.put("ordersNowMoney",ordersNowMoney);
        result.put("ordersNowCount",ordersNowCount);
        result.put("ordersCount1",ordersCount1);
        result.put("ordersCount2",ordersCount2);
        result.put("userMoney",userMoney);
        return Result.success().put("data",result);
    }


    @GetMapping("/selectChannelCarOrdersCount")
    @ApiOperation("渠道维修统计")
    public Result selectChannelCarOrdersCount(Long userId){
        String dateTime = DateUtils.format(new Date(), DateUtils.DATE_PATTERN);
        //今日服务数
        int serviceNowCount = carOrdersService.count(new QueryWrapper<CarOrders>().eq("channel_user_id", userId)
                .like("create_time",dateTime));
        //总服务数
        int serviceCount = carOrdersService.count(new QueryWrapper<CarOrders>().eq("channel_user_id", userId));
        //今日客户数
        Integer userNowCount = carOrdersService.selectCarUserNameCount(null, dateTime,userId);
        //总客户数
        Integer userCount = carOrdersService.selectCarUserNameCount(null, null,userId);

        Map<String,Integer> result=new HashMap<>();
        result.put("serviceNowCount",serviceNowCount);
        result.put("serviceCount",serviceCount);
        result.put("userNowCount",userNowCount);
        result.put("userCount",userCount);
        return Result.success().put("data",result);
    }


    @GetMapping("/selectCarOrdersShareholderCountByChannel")
    @ApiOperation("渠道统计")
    public Result selectCarOrdersShareholderCountByChannel(Long userId){
        String dateTime = DateUtils.format(new Date(), DateUtils.DATE_PATTERN);
        //总收益
        Double sumMoney = carOrdersService.selectCarSumMoney(null,userId);
        //总订单数
        int serviceCount = carOrdersService.count(new QueryWrapper<CarOrders>().eq("channel_user_id",userId));
        //总客户数
        Integer userCount = carOrdersService.selectCarUserNameCount(null, null,userId);

        //订单数据
        //订单收入
        Double ordersMoney= sumMoney;
        //总订单数
        int ordersCount= serviceCount;
        //今日收入
        Double ordersNowMoney = carOrdersService.selectCarSumMoney(dateTime,userId);
        //今日订单数
        int ordersNowCount = carOrdersService.count(new QueryWrapper<CarOrders>().eq("channel_user_id",userId).like("create_time", dateTime));

        //订单管理
        //全部 ordersCount
        //进行中
        int ordersCount1 = carOrdersService.count(new QueryWrapper<CarOrders>().eq("channel_user_id",userId).eq("status",1));
        //已完成
        int ordersCount2 = carOrdersService.count(new QueryWrapper<CarOrders>().eq("channel_user_id",userId).eq("status",2));

        //收益管理
        UserMoney userMoney = userMoneyService.selectUserMoneyByUserId(userId);

        Map<String,Object> result=new HashMap<>();
        result.put("sumMoney",sumMoney);
        result.put("serviceCount",serviceCount);
        result.put("userCount",userCount);
        result.put("ordersMoney",ordersMoney);
        result.put("ordersCount",ordersCount);
        result.put("ordersNowMoney",ordersNowMoney);
        result.put("ordersNowCount",ordersNowCount);
        result.put("ordersCount1",ordersCount1);
        result.put("ordersCount2",ordersCount2);
        result.put("userMoney",userMoney);
        return Result.success().put("data",result);
    }

    @GetMapping("/selectCarOrdersCountByTime")
    @ApiOperation("订单统计")
    public Result selectCarOrdersCountByTime(String time,Integer flag){
        if(flag==2){
            time=time.substring(0,7);
        }else if(flag==3){
            time=time.substring(0,4);
        }
        //总数
        int count = carOrdersService.count(new QueryWrapper<CarOrders>().like("create_time",time));
        //服务中
        int count1 = carOrdersService.count(new QueryWrapper<CarOrders>().eq("status",1).like("create_time",time));
        //已完成
        int count2 = carOrdersService.count(new QueryWrapper<CarOrders>().eq("status",2).like("create_time",time));

        Map<String,Integer> result=new HashMap<>();
        result.put("count",count);
        result.put("count1",count1);
        result.put("count2",count2);
        return Result.success().put("data",result);
    }


}