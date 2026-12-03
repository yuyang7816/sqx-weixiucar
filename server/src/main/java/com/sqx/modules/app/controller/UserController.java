package com.sqx.modules.app.controller;

import com.alibaba.fastjson.JSONObject;
import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.sqx.common.utils.DateUtils;
import com.sqx.common.utils.PageUtils;
import com.sqx.common.utils.Result;
import com.sqx.modules.app.dao.UserCertificationDao;
import com.sqx.modules.app.dao.UserMoneyDao;
import com.sqx.modules.app.entity.*;
import com.sqx.modules.app.response.HomeMessageResponse;
import com.sqx.modules.app.response.UserMessageResponse;
import com.sqx.modules.app.service.*;
import com.sqx.modules.carOrders.dao.CarOrdersDao;
import com.sqx.modules.integral.entity.UserIntegral;
import com.sqx.modules.integral.entity.UserIntegralDetails;
import com.sqx.modules.integral.service.UserIntegralDetailsService;
import com.sqx.modules.integral.service.UserIntegralService;
import com.sqx.modules.pay.entity.PayDetails;
import com.sqx.modules.pay.service.PayDetailsService;
import com.sqx.modules.sys.controller.AbstractController;
import com.sqx.modules.utils.AmountCalUtils;
import com.sqx.modules.utils.HttpClientUtil;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import io.swagger.annotations.ApiParam;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

/**
 * @author fang
 * @date 2020/7/30
 */
@RestController
@Api(value = "用户管理", tags = {"用户管理"})
@RequestMapping(value = "/user")
public class UserController  extends AbstractController {

    @Autowired
    private UserService userService;
    @Autowired
    private UserMoneyDetailsService userMoneyDetailsService;
    @Autowired
    private UserMoneyService userMoneyService;
    @Autowired
    private PayDetailsService payDetailsService;
    @Autowired
    private CarOrdersDao carOrdersDao;
    @Autowired
    private UserIntegralService userIntegralService;
    @Autowired
    private UserIntegralDetailsService userIntegralDetailsService;

    @RequestMapping(value = "/insertUser", method = RequestMethod.POST)
    @ApiOperation("添加用户")
    @ResponseBody
    public Result insertUser(@RequestBody UserEntity userEntity)  {
        return userService.insertUser(userEntity);
    }

    @RequestMapping(value = "/selectUserByInvitationCode", method = RequestMethod.GET)
    @ApiOperation("获取用户详细信息")
    @ResponseBody
    public Result selectUserByInvitationCode(String invitationCode) {
        Map<String, Object> map = new HashMap<>();
        UserEntity userEntity = userService.queryByInvitationCode(invitationCode);
        Long userId=userEntity.getUserId();
        UserMoney userMoney = userMoneyService.selectUserMoneyByUserId(userId);
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        String date = simpleDateFormat.format(new Date());
        //查询本月充值
        Double consume = payDetailsService.instantselectSumPay(date, userId);
        //查询本月提现
        Double income = userMoneyDetailsService.monthIncome(date, userId);


        map.put("userEntity", userEntity);
        map.put("userMoney", userMoney);
        map.put("consume", consume);
        map.put("income", income);
        return Result.success().put("data", map);
    }


    @RequestMapping(value = "/{userId}", method = RequestMethod.GET)
    @ApiOperation("获取用户详细信息")
    @ResponseBody
    public Result selectUserById(@ApiParam("用户id") @PathVariable Long userId) {
        Map<String, Object> map = new HashMap<>();
        UserEntity userEntity = userService.queryByUserId(userId);
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        UserMoney userMoney = userMoneyService.selectUserMoneyByUserId(userId);
        String date = simpleDateFormat.format(new Date());
        //查询本月充值
        Double consume = payDetailsService.instantselectSumPay(date, userId);
        //查询本月提现
        Double income = userMoneyDetailsService.monthIncome(date, userId);


        map.put("userEntity", userEntity);
        map.put("userMoney", userMoney);
        map.put("consume", consume);
        map.put("income", income);
        return Result.success().put("data", map);
    }

    @RequestMapping(value = "/addCannotMoney/{userId}/{money}/{type}", method = RequestMethod.POST)
    @ApiOperation("修改金额")
    @ResponseBody
    public Result addCannotMoney(@PathVariable("userId") Long userId,@PathVariable("money") Double money,@PathVariable("type") Integer type){
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        String format = simpleDateFormat.format(new Date());
        if(type==1){
            userMoneyService.updateMoney(1,userId,money);
            UserMoneyDetails userMoneyDetails=new UserMoneyDetails();
            userMoneyDetails.setMoney(BigDecimal.valueOf(money));
            userMoneyDetails.setUserId(userId);
            userMoneyDetails.setContent("系统充值："+money);
            userMoneyDetails.setTitle("系统充值金额");
            userMoneyDetails.setType(1);
            userMoneyDetails.setCreateTime(format);
            userMoneyDetailsService.save(userMoneyDetails);
        }else{
            userMoneyService.updateMoney(2,userId,money);
            UserMoneyDetails userMoneyDetails=new UserMoneyDetails();
            userMoneyDetails.setMoney(BigDecimal.valueOf(money));
            userMoneyDetails.setUserId(userId);
            userMoneyDetails.setContent("系统减少："+money);
            userMoneyDetails.setTitle("系统减少金额");
            userMoneyDetails.setType(2);
            userMoneyDetails.setCreateTime(format);
            userMoneyDetailsService.save(userMoneyDetails);
        }
        return Result.success();
    }

    @RequestMapping(value = "/updateUserMoney", method = RequestMethod.POST)
    @ApiOperation("修改用户金额")
    @ResponseBody
    public Result updateUserMoney(Long userId,Double money,Integer type,String title,String content){
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        String format = simpleDateFormat.format(new Date());
        userMoneyService.updateUserMoneys(type,userId,money);
        UserMoneyDetails userMoneyDetails=new UserMoneyDetails();
        userMoneyDetails.setMoney(BigDecimal.valueOf(money));
        userMoneyDetails.setUserId(userId);
        userMoneyDetails.setContent(content);
        userMoneyDetails.setTitle(title);
        userMoneyDetails.setType(type);
        userMoneyDetails.setCreateTime(format);
        userMoneyDetails.setClassify(2);
        userMoneyDetailsService.save(userMoneyDetails);
        if(type==2){
            userIntegralService.updateIntegral(2,userId,money);
            UserIntegralDetails userIntegralDetails=new UserIntegralDetails();
            userIntegralDetails.setType(2);
            userIntegralDetails.setContent("增加积分："+money);
            userIntegralDetails.setUserId(userId);
            userIntegralDetails.setNum(BigDecimal.valueOf(money));
            userIntegralDetails.setCreateTime(DateUtils.format(new Date()));
            userIntegralDetails.setClassify(2);
            userIntegralDetailsService.save(userIntegralDetails);
        }
        return Result.success();
    }

    @RequestMapping(value = "/cashMoney", method = RequestMethod.POST)
    @ApiOperation("结算收益")
    @ResponseBody
    public Result cashMoney(Long userId,BigDecimal money){
        userMoneyService.updateMoney(2,userId,money.doubleValue());
        userMoneyService.updateCashMoney(1,userId,money.doubleValue());
        UserMoneyDetails userMoneyDetails=new UserMoneyDetails();
        userMoneyDetails.setMoney(money);
        userMoneyDetails.setUserId(userId);
        userMoneyDetails.setContent("扣除待结算："+money);
        userMoneyDetails.setTitle("股份结算");
        userMoneyDetails.setType(2);
        userMoneyDetails.setCreateTime(DateUtils.format(new Date()));
        userMoneyDetails.setClassify(1);
        userMoneyDetailsService.save(userMoneyDetails);
        return Result.success();
    }

    @RequestMapping(value = "/cashChannelMoney", method = RequestMethod.POST)
    @ApiOperation("结算收益")
    @ResponseBody
    public Result cashChannelMoney(Long userId,BigDecimal money){
        userMoneyService.updateChannelMoney(2,userId,money.doubleValue());
        userMoneyService.updateChannelCashMoney(1,userId,money.doubleValue());
        UserMoneyDetails userMoneyDetails=new UserMoneyDetails();
        userMoneyDetails.setMoney(money);
        userMoneyDetails.setUserId(userId);
        userMoneyDetails.setContent("扣除待结算："+money);
        userMoneyDetails.setTitle("渠道结算");
        userMoneyDetails.setType(2);
        userMoneyDetails.setCreateTime(DateUtils.format(new Date()));
        userMoneyDetails.setClassify(3);
        userMoneyDetailsService.save(userMoneyDetails);
        return Result.success();
    }


    @RequestMapping(value = "/selectUserList", method = RequestMethod.GET)
    @ApiOperation("查询所有用户列表")
    @ResponseBody
    public Result selectUserList(Integer page, Integer limit, String phone, Integer sex, String platform,
                                 String sysPhone, Integer status,String startTime,String endTime,
                                 String userName,String inviterCode,String date,String roleType) {
        return Result.success().put("data", userService.selectUserPage(page, limit, phone, sex, platform, sysPhone, status,
                startTime, endTime, userName, inviterCode, date, roleType));
    }

    @RequestMapping(value = "/deleteUserByUserId/{userId}", method = RequestMethod.POST)
    @ApiOperation("删除用户")
    @ResponseBody
    public Result deleteUserByUserId(@PathVariable("userId") Long userId) {
        userService.removeById(userId);
        return Result.success();
    }

    @RequestMapping(value = "/updateUserByUserId", method = RequestMethod.POST)
    @ApiOperation("修改用户")
    @ResponseBody
    public Result updateUserByUserId(@RequestBody UserEntity userEntity) {
        UserEntity userEntity1 = userService.selectUserById(userEntity.getUserId());
        if(StringUtils.isNotBlank(userEntity.getPhone())){
            if(userEntity1.getPhone()!=null && !userEntity1.getPhone().equals(userEntity.getPhone())){
                int phone = userService.count(new QueryWrapper<UserEntity>().eq("phone", userEntity.getPhone()));
                if(phone>0){
                    return Result.error("当前手机号已被注册！");
                }
            }
        }
        if(StringUtils.isNotBlank(userEntity.getInvitationCode())){
            userService.update(null, Wrappers.<UserEntity>lambdaUpdate()
                    .set(UserEntity::getInviterCode,userEntity.getInvitationCode())
                    .eq(UserEntity::getInviterCode,userEntity1.getInvitationCode()));
        }
        userService.updateById(userEntity);
        return Result.success();
    }

    @PostMapping("/updateUserIntInviterCode")
    @ApiOperation("修改用户邀请人邀请码")
    public Result updateUserIntInviterCode(Long userId,String inviterCode){
        UserEntity userEntity = userService.selectUserById(userId);
        UserEntity userEntity1 = userService.queryByInvitationCode(inviterCode);
        if(userEntity1==null){
            return Result.error("邀请码用户不存在！");
        }
        userEntity.setInviterCode(inviterCode);
        userService.updateById(userEntity);
        return Result.success();
    }

    @RequestMapping(value = "/updateUserStatusByUserId", method = RequestMethod.GET)
    @ApiOperation("禁用或启用用户")
    @ResponseBody
    public Result updateUserByUserId(Long userId) {
        UserEntity byId = userService.getById(userId);
        if (byId.getStatus().equals(1)) {
            byId.setStatus(2);
        } else {
            byId.setStatus(1);
        }
        userService.updateById(byId);
        return Result.success();
    }


    /**
     * 获取openid
     *
     * @param code 微信code
     * @return openid
     */
    @GetMapping("/openId/{code:.+}/{userId}")
    @ApiOperation("根据code获取openid")
    public Result getOpenid(@PathVariable("code") String code, @PathVariable("userId") Long userId) {
        return userService.getOpenId(code, userId);
    }

    /**
     * 信息分析
     *
     * @return
     */
    @GetMapping("/homeMessage")
    @ApiOperation("信息分析")
    public Result homeMessage() {
        HomeMessageResponse homeMessageResponse = new HomeMessageResponse();
        //   0查总   1查天  2查月  3查年
        //设置总用户人数
        homeMessageResponse.setTotalUsers(userService.queryUserCount(0, null));
        //设置今日新增
        homeMessageResponse.setNewToday(userService.queryUserCount(1, null));
        //设置本月新增
        homeMessageResponse.setNewMonth(userService.queryUserCount(2, null));
        //设置本年新增
        homeMessageResponse.setNewYear(userService.queryUserCount(3, null));

        //设置总收入
        homeMessageResponse.setTotalRevenue(carOrdersDao.selectCarSumMoney(null,null));
        //设置今日收入
        homeMessageResponse.setTodayRevenue(carOrdersDao.selectCarSumMoney(DateUtils.format(new Date(),DateUtils.DATE_PATTERN),null));
        //设置本月收入
        homeMessageResponse.setMonthRevenue(carOrdersDao.selectCarSumMoney(DateUtils.format(new Date(),"yyyy-MM"),null));
        //设置本年收入
        homeMessageResponse.setYearRevenue(carOrdersDao.selectCarSumMoney(DateUtils.format(new Date(),"yyyy"),null));

        return Result.success().put("data", homeMessageResponse);
    }

    /**
     * 接单分析
     *
     * @return
     */
    @GetMapping("/takingOrdersMessage")
    @ApiOperation("接单分析")
    public Result takingOrdersMessage(Long page, Long limit, String date, Long type) {
        Page<Map<String, Object>> iPage = new Page<>(page, limit);
        return userService.takingOrdersMessage(iPage, type, date);
    }

    /**
     * 用户分析
     */
    @GetMapping("/userMessage")
    @ApiOperation("用户分析")
    public Result userMessage(String date, int type) {
        UserMessageResponse userMessageResponse = new UserMessageResponse();
        userMessageResponse.setTotalNumber(userService.queryUserCount(type, date));
        userMessageResponse.setVipUserNumber(userService.userMessage(date, type));
        userMessageResponse.setUserNumber(userService.queryUserCount(type, date) - userService.userMessage(date, type));
        return Result.success().put("data", userMessageResponse);
    }

    @GetMapping("/userPlatform")
    @ApiOperation("用户来源统计")
    public Result userPlatForm(String data,Integer type){

        int userCount = userService.queryUserCount(type, data);
        int roleType1 = userService.queryUserCountByRoleType(type, data,1);
        int roleType2 = userService.queryUserCountByRoleType(type, data,2);
        int roleType3 = userService.queryUserCountByRoleType(type, data,3);
        Map<String,Object> result=new HashMap<>();
        result.put("userCount",userCount);
        result.put("roleType1",roleType1);
        result.put("roleType2",roleType2);
        result.put("roleType3",roleType3);
        return Result.success().put("data",result);
    }

    @GetMapping("/selectUserByOrdersCount")
    @ApiOperation("根据接单数量进行排序")
    public Result selectUserByOrdersCount(Integer page,Integer limit){
        return userService.selectUserByOrdersCount(page, limit);
    }



}