package com.coffee.service.impl;

import com.coffee.entity.CartItem;
import com.coffee.entity.Coffee;
import com.coffee.entity.DiscountStrategy;
import com.coffee.entity.Order;
import com.coffee.entity.OrderItem;
import com.coffee.entity.OrderTotals;
import com.coffee.entity.User;
import com.coffee.mapper.CoffeeMapper;
import com.coffee.mapper.DiscountStrategyMapper;
import com.coffee.mapper.OrderItemMapper;
import com.coffee.mapper.OrderMapper;
import com.coffee.service.OrderService;
import com.coffee.util.DiscountCalculator;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Map;

@Service
public class OrderServiceImpl implements OrderService {
    @Resource
    private CoffeeMapper coffeeMapper;
    @Resource
    private DiscountStrategyMapper strategyMapper;
    @Resource
    private OrderMapper orderMapper;
    @Resource
    private OrderItemMapper orderItemMapper;
    @Resource
    private DiscountCalculator discountCalculator;

    @Override
    public OrderTotals calculateCart(Map<Integer, Integer> cart) {
        OrderTotals totals = new OrderTotals();
        if (cart == null || cart.isEmpty()) {
            return totals;
        }
        for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
            Coffee coffee = coffeeMapper.findById(entry.getKey());
            Integer quantity = entry.getValue();
            if (coffee == null || quantity == null || quantity <= 0 || coffee.getStatus() == null || coffee.getStatus() != 1) {
                continue;
            }
            DiscountStrategy strategy = null;
            if (coffee.getStrategyId() != null) {
                strategy = strategyMapper.findById(coffee.getStrategyId());
            }
            BigDecimal originalAmount = coffee.getPrice().multiply(new BigDecimal(quantity));
            BigDecimal actualAmount = discountCalculator.calculatePayAmount(coffee.getPrice(), quantity, strategy);
            BigDecimal discountAmount = originalAmount.subtract(actualAmount).setScale(2, RoundingMode.HALF_UP);

            CartItem item = new CartItem();
            item.setCoffee(coffee);
            item.setQuantity(quantity);
            item.setOriginalAmount(originalAmount.setScale(2, RoundingMode.HALF_UP));
            item.setActualAmount(actualAmount);
            item.setDiscountAmount(discountAmount);
            item.setStrategyName(strategy == null ? "无折扣" : strategy.getName());

            totals.getItems().add(item);
            totals.setTotalAmount(totals.getTotalAmount().add(item.getOriginalAmount()));
            totals.setDiscountAmount(totals.getDiscountAmount().add(item.getDiscountAmount()));
            totals.setPayAmount(totals.getPayAmount().add(item.getActualAmount()));
        }
        return totals;
    }

    @Override
    @Transactional
    public Order createOrder(User user, Map<Integer, Integer> cart) {
        OrderTotals totals = calculateCart(cart);
        if (totals.getItems().isEmpty()) {
            throw new IllegalArgumentException("购物车为空");
        }

        Order order = new Order();
        order.setUserId(user.getId());
        order.setOrderNo(buildOrderNo(user.getId()));
        order.setTotalAmount(totals.getTotalAmount());
        order.setDiscountAmount(totals.getDiscountAmount());
        order.setPayAmount(totals.getPayAmount());
        order.setStatus("PAID");
        orderMapper.insert(order);

        for (CartItem cartItem : totals.getItems()) {
            Coffee coffee = cartItem.getCoffee();
            int changed = coffeeMapper.decreaseStock(coffee.getId(), cartItem.getQuantity());
            if (changed == 0) {
                throw new IllegalStateException(coffee.getName() + "库存不足");
            }
            OrderItem item = new OrderItem();
            item.setOrderId(order.getId());
            item.setCoffeeId(coffee.getId());
            item.setCoffeeName(coffee.getName());
            item.setOriginalPrice(coffee.getPrice());
            item.setQuantity(cartItem.getQuantity());
            item.setOriginalAmount(cartItem.getOriginalAmount());
            item.setDiscountAmount(cartItem.getDiscountAmount());
            item.setActualAmount(cartItem.getActualAmount());
            orderItemMapper.insert(item);
        }
        return orderMapper.findById(order.getId());
    }

    @Override
    public Order findById(Integer id) {
        Order order = orderMapper.findById(id);
        if (order != null) {
            order.setItems(orderItemMapper.findByOrderId(id));
        }
        return order;
    }

    @Override
    public List<Order> findAll(String keyword) {
        return orderMapper.findAll(keyword);
    }

    @Override
    public List<Order> findByUserId(Integer userId) {
        return orderMapper.findByUserId(userId);
    }

    @Override
    public void updateStatus(Integer id, String status) {
        orderMapper.updateStatus(id, status);
    }

    @Override
    @Transactional
    public void delete(Integer id) {
        orderItemMapper.deleteByOrderId(id);
        orderMapper.delete(id);
    }

    private String buildOrderNo(Integer userId) {
        return new SimpleDateFormat("yyyyMMddHHmmssSSS").format(new Date()) + String.format("%04d", userId);
    }
}
