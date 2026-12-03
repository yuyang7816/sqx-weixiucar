package com.sqx.modules.app.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.sqx.common.utils.DateUtils;
import com.sqx.common.utils.PageUtils;
import com.sqx.common.utils.Result;
import com.sqx.modules.app.dao.*;
import com.sqx.modules.app.entity.*;
import com.sqx.modules.app.service.*;
import com.sqx.modules.message.entity.MessageInfo;
import com.sqx.modules.message.service.MessageService;
import jodd.util.StringUtil;
import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang.StringUtils;
import org.apache.ibatis.annotations.Param;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.RequestAttribute;

import java.math.BigDecimal;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;

@Service
@Slf4j
public class UserMoneyServiceImpl extends ServiceImpl<UserMoneyDao, UserMoney> implements UserMoneyService {
    @Autowired
    private UserMoneyDetailsDao userMoneyDetailsDao;
    @Autowired
    private UserVipDao userVipDao;
    @Autowired
    private VipDetailsDao vipDetailsDao;
    @Autowired
    private UserDao userDao;
    @Autowired
    private UserMoneyDetailsService userMoneyDetailsService;
    @Autowired
    private MessageService messageService;
    @Autowired
    private UserService userService;
    @Autowired
    private UserMoneyService userMoneyService;


    @Override
    public void updateChannelMoney(int i, Long userId, double money) {
        baseMapper.updateChannelMoney(i, userId, money);
    }

    @Override
    public void updateChannelSumMoney(int i, Long userId, double money) {
        baseMapper.updateChannelSumMoney(i, userId, money);
    }

    @Override
    public void updateChannelCashMoney(int i, Long userId, double money) {
        baseMapper.updateChannelCashMoney(i, userId, money);
    }

    @Override
    public void updateMoney(int i, Long userId, double money) {
        baseMapper.updateMayMoney(i, userId, money);
    }

    @Override
    public void updateUserMoneys(int i, Long userId, double money) {
        baseMapper.updateUserMoneys(i, userId, money);
    }

    @Override
    public void updateSumMoney(int i, Long userId, double money) {
        baseMapper.updateSumMoney(i, userId, money);
    }

    @Override
    public void updateCashMoney(int i, Long userId, double money) {
        baseMapper.updateCashMoney(i, userId, money);
    }

    @Override
    public UserMoney selectUserMoneyByUserId(Long userId) {
        UserMoney userMoney = baseMapper.selectOne(new QueryWrapper<UserMoney>().eq("user_id", userId));
        if (userMoney == null) {
            userMoney = new UserMoney();
            userMoney.setUserId(userId);
            userMoney.setMoney(BigDecimal.ZERO);
            userMoney.setCashMoney(BigDecimal.ZERO);
            userMoney.setSumMoney(BigDecimal.ZERO);
            userMoney.setUserMoneys(BigDecimal.ZERO);
            userMoney.setChannelMoney(BigDecimal.ZERO);
            userMoney.setChannelCashMoney(BigDecimal.ZERO);
            userMoney.setChannelSumMoney(BigDecimal.ZERO);
            baseMapper.insert(userMoney);
        }
        return userMoney;
    }

    @Override
    public Double selectMyProfit(Long userId) {

        return userMoneyDetailsDao.selectMyProfit(userId);
    }

    @Override
    public PageUtils balanceDetailed(Long userId, Page<UserMoneyDetails> pages) {
        return new PageUtils(userMoneyDetailsDao.selectUserMoneyDetailsUserId(pages,userId));
    }

    @Override
    public PageUtils selectInviteMoneyDetailsUserId(Long userId, Page<UserMoneyDetails> pages) {
        return new PageUtils(userMoneyDetailsDao.selectInviteMoneyDetailsUserId(pages,userId));
    }


    @Override
    public PageUtils selectShopUserMoneyDetailsList(Long userId, Page<UserMoneyDetails> pages) {
        return new PageUtils(userMoneyDetailsDao.selectPage(pages,new QueryWrapper<UserMoneyDetails>().eq("shop_user_id",userId).orderByDesc("create_time ")));
    }

    @Override
    public Result transferAccounts(Long userId, String phone,BigDecimal money){
        UserEntity userEntity = userService.queryByPhone(phone);
        if(userEntity==null){
            return Result.error("手机号用户不存在！");
        }
        if(userEntity.getUserId().equals(userId)){
            return Result.error("不能给自己转账！");
        }
        if(money.doubleValue()<0){
            return Result.error("请输入正确的转账金额！");
        }
        UserMoney userMoney = userMoneyService.selectUserMoneyByUserId(userId);
        if(money.doubleValue()>userMoney.getMoney().doubleValue()){
            return Result.error("账户余额不足！");
        }
        String createTime = DateUtils.format(new Date());
        userMoneyService.updateMoney(2,userId,money.doubleValue());
        UserMoneyDetails userMoneyDetails=new UserMoneyDetails();
        userMoneyDetails.setMoney(money);
        userMoneyDetails.setUserId(userId);
        userMoneyDetails.setContent("转出金额："+money);
        userMoneyDetails.setTitle("转账："+phone);
        userMoneyDetails.setType(2);
        userMoneyDetails.setCreateTime(createTime);
        userMoneyDetailsService.save(userMoneyDetails);
        UserEntity userEntity1 = userService.selectUserById(userId);
        userMoneyService.updateMoney(1,userEntity.getUserId(),money.doubleValue());
        userMoneyDetails=new UserMoneyDetails();
        userMoneyDetails.setMoney(money);
        userMoneyDetails.setUserId(userEntity.getUserId());
        userMoneyDetails.setContent("收到金额："+money);
        userMoneyDetails.setTitle("收到转账："+userEntity1.getPhone());
        userMoneyDetails.setType(1);
        userMoneyDetails.setCreateTime(createTime);
        userMoneyDetailsService.save(userMoneyDetails);
        return Result.success();
    }


}
