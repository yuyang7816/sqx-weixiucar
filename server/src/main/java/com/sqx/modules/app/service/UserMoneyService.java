package com.sqx.modules.app.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.sqx.common.utils.PageUtils;
import com.sqx.common.utils.Result;
import com.sqx.modules.app.entity.UserMoney;
import com.sqx.modules.app.entity.UserMoneyDetails;
import org.springframework.web.bind.annotation.RequestAttribute;

import java.math.BigDecimal;

public interface UserMoneyService extends IService<UserMoney> {

    void updateChannelMoney(int i, Long userId, double money);

    void updateChannelSumMoney(int i, Long userId, double money);

    void updateChannelCashMoney(int i, Long userId, double money);

    UserMoney selectUserMoneyByUserId(Long userId);

    void updateMoney(int i, Long userId, double money);

    void updateUserMoneys(int i, Long userId, double money);

    void updateSumMoney(int i, Long userId, double money);

    void updateCashMoney(int i, Long userId, double money);

    Double selectMyProfit(Long userId);

    PageUtils balanceDetailed(Long userId, Page<UserMoneyDetails> ipage);

    PageUtils selectInviteMoneyDetailsUserId(Long userId, Page<UserMoneyDetails> pages);

    PageUtils selectShopUserMoneyDetailsList(Long userId, Page<UserMoneyDetails> pages);

    Result transferAccounts(Long userId, String phone,BigDecimal money);
}
