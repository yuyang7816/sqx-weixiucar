package com.sqx.modules.app.controller.app;


import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.sqx.common.utils.DateUtils;
import com.sqx.common.utils.PageUtils;
import com.sqx.common.utils.Result;
import com.sqx.modules.app.annotation.Login;
import com.sqx.modules.app.annotation.LoginUser;
import com.sqx.modules.app.dao.UserCertificationDao;
import com.sqx.modules.app.dao.UserVipDao;
import com.sqx.modules.app.entity.*;
import com.sqx.modules.app.service.*;
import com.sqx.modules.common.service.CommonInfoService;
import com.sqx.modules.integral.entity.UserIntegral;
import com.sqx.modules.integral.entity.UserIntegralDetails;
import com.sqx.modules.integral.service.UserIntegralDetailsService;
import com.sqx.modules.integral.service.UserIntegralService;
import com.sqx.modules.utils.InvitationCodeUtil;
import com.sqx.modules.utils.MD5Util;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import io.swagger.annotations.ApiParam;
import org.apache.commons.codec.digest.DigestUtils;
import org.checkerframework.checker.units.qual.A;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * APP登录授权
 */
@RestController
@RequestMapping("/app/user")
@Api(value = "APP管理", tags = {"APP管理"})
public class AppController {

    @Autowired
    private UserService userService;
    @Autowired
    private AppService appService;
    @Autowired
    private CommonInfoService commonInfoService;
    @Autowired
    private UserVipService userVipService;
    @Autowired
    private UserMoneyService userMoneyService;
    @Autowired
    private UserIntegralService userIntegralService;
    @Autowired
    private UserMoneyDetailsService userMoneyDetailsService;
    @Autowired
    private UserIntegralDetailsService userIntegralDetailsService;

    @Login
    @GetMapping("/selectUserDetailsCount")
    @ApiOperation("查询用户信息数据数量")
    public Result selectUserDetailsCount(@RequestAttribute Long userId){
        //我的钱包
        UserMoney userMoney = userMoneyService.selectUserMoneyByUserId(userId);
        //我的积分
        UserIntegral userIntegral = userIntegralService.selectById(userId);
        Map<String,Object> result=new HashMap<>();
        result.put("userMoney",userMoney.getMoney());
        result.put("userIntegral",userIntegral.getIntegralNum());
        return Result.success().put("data",result);
    }


    @Login
    @PostMapping("/updateSendMsg")
    @ApiOperation("修改是否接受消息推送")
    public Result updateSendMsg(@LoginUser UserEntity user,Integer isSendMsg){
        user.setIsSendMsg(isSendMsg);
        userService.updateById(user);
        return Result.success();
    }


    @Login
    @RequestMapping(value = "/updatePwd", method = RequestMethod.POST)
    @ResponseBody
    @ApiOperation("用户端修改密码")
    public Result updatePwd(@LoginUser UserEntity user, String pwd, String oldPwd) {
        if (!user.getPassword().equals(DigestUtils.sha256Hex(oldPwd))) {
            return Result.error("原始密码不正确！");
        }
        if (pwd.equals(oldPwd)) {
            return Result.error("新密码不能与旧密码相同！");
        }
        user.setPassword(DigestUtils.sha256Hex(pwd));
        userService.updateById(user);
        return Result.success();
    }

    @Login
    @RequestMapping(value = "/updatePhone", method = RequestMethod.POST)
    @ApiOperation("用户端换绑手机号")
    @ResponseBody
    public Result updatePhone(@RequestAttribute("userId") Long userId, @RequestParam String phone, @RequestParam String msg) {
        return userService.updatePhone(phone, msg, userId);
    }

    @Login
    @RequestMapping(value = "/updateUser", method = RequestMethod.POST)
    @ApiOperation("用户修改个人信息")
    @ResponseBody
    public Result updateUser(@RequestBody UserEntity userEntity,@RequestAttribute("userId") Long userId) {
        userEntity.setUserId(userId);
        userService.updateById(userEntity);
        return Result.success();
    }

    @Login
    @RequestMapping(value = "/updateUserImageUrl", method = RequestMethod.POST)
    @ApiOperation("用户修改头像")
    @ResponseBody
    public Result updateUserImageUrl(@LoginUser UserEntity user, String avatar) {
        user.setAvatar(avatar);
        userService.updateById(user);
        return Result.success();
    }

    @Login
    @RequestMapping(value = "/updateUserName", method = RequestMethod.POST)
    @ApiOperation("用户修改昵称")
    @ResponseBody
    public Result updateUserName(@LoginUser UserEntity user, String userName) {
        user.setUserName(userName);
        userService.updateById(user);
        return Result.success();
    }

    @Login
    @RequestMapping(value = "/selectUserById", method = RequestMethod.GET)
    @ApiOperation("获取用户详细信息")
    @ResponseBody
    public Result selectUserById(@LoginUser UserEntity user, HttpServletRequest request) {
        return userService.selectUserDetails(user, request);
    }


    @RequestMapping(value = "/selectNewApp", method = RequestMethod.GET)
    @ApiOperation("升级检测")
    @ResponseBody
    public Result selectNewApp() {
        return Result.success().put("data", appService.selectNewApp());
    }

    @RequestMapping(value = "/updateClientId", method = RequestMethod.POST)
    @ApiOperation("用户端绑定消息推送clientId")
    @ResponseBody
    @Login
    public Result updateClientId(String clientId,@RequestAttribute Long userId,Integer sysPhone) {
        UserEntity userEntity = userService.getById(userId);
        if (userEntity != null) {
            //检查是否有其他用户设置这个clientId 如果有 则清除其他用户
            userService.updateUserClientIdIsNull(clientId);
            userEntity.setClientid(clientId);
            userEntity.setSysPhone(sysPhone);
            userService.updateById(userEntity);
            return Result.success();
        }
        return Result.error("用户不存在！");
    }

    @GetMapping("/selectUserByUserId")
    @ApiOperation("查看用户信息")
    @ResponseBody
    @Login
    public Result selectUserByUserId(@LoginUser UserEntity user,Long userId){
        return userService.selectUserByUserId(userId,user.getUserId());
    }

    @GetMapping("/selectUserDetailsByUserId")
    @ApiOperation("查询用户主页信息")
    @ResponseBody
    public Result selectUserDetailsByUserId(Long userId){
        return userService.selectUserDetailsByUserId(userId);
    }

    @GetMapping("/selectUserByOrdersCount")
    @ApiOperation("根据接单数量进行排序")
    public Result selectUserByOrdersCount(Integer page,Integer limit){
        return userService.selectUserByOrdersCount(page, limit);
    }

    @GetMapping("/selectUserByGood")
    @ApiOperation("查询给我点赞的用户列表")
    public Result selectUserByGood(Integer page,Integer limit,Long userId){
        return userService.selectUserByGood(page, limit, userId);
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

    @Login
    @RequestMapping(value = "/selectUserList", method = RequestMethod.GET)
    @ApiOperation("查询所有用户列表")
    @ResponseBody
    public Result selectUserList(Integer page, Integer limit, String phone, Integer sex, String platform,
                                 String sysPhone, Integer status,String startTime,String endTime,
                                 String userName,String inviterCode,String date,String roleType) {
        return Result.success().put("data", userService.selectUserPage(page, limit, phone, sex, platform, sysPhone, status,
                startTime, endTime, userName, inviterCode, date, roleType));
    }

}
