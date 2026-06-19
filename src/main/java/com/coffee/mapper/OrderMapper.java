package com.coffee.mapper;

import com.coffee.entity.Order;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface OrderMapper {
    Order findById(@Param("id") Integer id);

    List<Order> findAll(@Param("keyword") String keyword);

    List<Order> findByUserId(@Param("userId") Integer userId);

    int insert(Order order);

    int updateStatus(@Param("id") Integer id, @Param("status") String status);

    int delete(@Param("id") Integer id);
}
