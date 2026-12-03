package com.sqx.modules.carOrders.dao;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.sqx.modules.carOrders.entity.CarOrders;
import com.sqx.modules.carOrders.entity.CarOrdersDetails;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;
import java.util.Map;


@Mapper
public interface CarOrdersDetailsDao extends BaseMapper<CarOrdersDetails> {



}
