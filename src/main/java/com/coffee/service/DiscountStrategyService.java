package com.coffee.service;

import com.coffee.entity.DiscountStrategy;

import java.util.List;

public interface DiscountStrategyService {
    DiscountStrategy findById(Integer id);

    List<DiscountStrategy> findAll();

    List<DiscountStrategy> findEnabled();

    void save(DiscountStrategy strategy);

    void delete(Integer id);
}
