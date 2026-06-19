package com.coffee.service;

import com.coffee.entity.Order;
import com.coffee.entity.OrderTotals;
import com.coffee.entity.User;

import java.util.List;
import java.util.Map;

public interface OrderService {
    OrderTotals calculateCart(Map<Integer, Integer> cart);

    Order createOrder(User user, Map<Integer, Integer> cart);

    Order findById(Integer id);

    List<Order> findAll(String keyword);

    List<Order> findByUserId(Integer userId);

    void updateStatus(Integer id, String status);

    void delete(Integer id);
}
