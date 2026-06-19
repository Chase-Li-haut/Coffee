package com.coffee.mapper;

import com.coffee.entity.OrderItem;
import com.coffee.entity.UserCoffeeStat;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface OrderItemMapper {
    List<OrderItem> findByOrderId(@Param("orderId") Integer orderId);

    int insert(OrderItem item);

    int deleteByOrderId(@Param("orderId") Integer orderId);

    List<UserCoffeeStat> findUserCoffeeStats();
}
