package com.sqx.modules.integral.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.sqx.modules.integral.entity.UserIntegral;

public interface UserIntegralService extends IService<UserIntegral> {

    UserIntegral selectById(Long id);

    int updateIntegral(int type, Long userId, Double num);

}
