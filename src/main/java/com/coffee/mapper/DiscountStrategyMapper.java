package com.coffee.mapper;

import com.coffee.entity.DiscountStrategy;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface DiscountStrategyMapper {
    DiscountStrategy findById(@Param("id") Integer id);

    List<DiscountStrategy> findAll();

    List<DiscountStrategy> findEnabled();

    int insert(DiscountStrategy strategy);

    int update(DiscountStrategy strategy);

    int delete(@Param("id") Integer id);
}
