package com.coffee.util;

import com.coffee.entity.DiscountStrategy;
import org.springframework.stereotype.Component;

import java.math.BigDecimal;
import java.math.RoundingMode;

@Component
public class DiscountCalculator {
    public BigDecimal calculatePayAmount(BigDecimal originalAmount, DiscountStrategy strategy) {
        if (originalAmount == null) {
            return BigDecimal.ZERO;
        }
        if (strategy == null || strategy.getEnabled() == null || !strategy.getEnabled()) {
            return scale(originalAmount);
        }
        if ("PERCENT".equals(strategy.getType())) {
            BigDecimal rate = defaultValue(strategy.getDiscountRate(), BigDecimal.ONE);
            return scale(originalAmount.multiply(rate));
        }
        if ("FULL_REDUCTION".equals(strategy.getType())) {
            BigDecimal threshold = defaultValue(strategy.getThresholdAmount(), BigDecimal.ZERO);
            BigDecimal reduce = defaultValue(strategy.getReduceAmount(), BigDecimal.ZERO);
            if (originalAmount.compareTo(threshold) >= 0) {
                return scale(originalAmount.subtract(reduce).max(BigDecimal.ZERO));
            }
        }
        if ("SECOND_HALF".equals(strategy.getType())) {
            return scale(originalAmount.multiply(new BigDecimal("0.75")));
        }
        return scale(originalAmount);
    }

    public BigDecimal calculatePayAmount(BigDecimal unitPrice, int quantity, DiscountStrategy strategy) {
        if (strategy == null || !"SECOND_HALF".equals(strategy.getType())) {
            return calculatePayAmount(unitPrice.multiply(new BigDecimal(quantity)), strategy);
        }
        int halfCount = quantity / 2;
        int fullCount = quantity - halfCount;
        BigDecimal amount = unitPrice.multiply(new BigDecimal(fullCount))
                .add(unitPrice.multiply(new BigDecimal("0.5")).multiply(new BigDecimal(halfCount)));
        return scale(amount);
    }

    public BigDecimal calculateDiscountAmount(BigDecimal originalAmount, DiscountStrategy strategy) {
        return scale(defaultValue(originalAmount, BigDecimal.ZERO).subtract(calculatePayAmount(originalAmount, strategy)));
    }

    private BigDecimal defaultValue(BigDecimal value, BigDecimal defaultValue) {
        return value == null ? defaultValue : value;
    }

    private BigDecimal scale(BigDecimal value) {
        return value.setScale(2, RoundingMode.HALF_UP);
    }
}
