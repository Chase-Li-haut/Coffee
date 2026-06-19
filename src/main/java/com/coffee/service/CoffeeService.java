package com.coffee.service;

import com.coffee.entity.Coffee;

import java.util.List;

public interface CoffeeService {
    Coffee findById(Integer id);

    List<Coffee> findAll(String keyword, Integer categoryId);

    List<Coffee> findAvailable(String keyword, Integer categoryId);

    List<Coffee> findHot(Integer limit);

    List<Coffee> findByIds(List<Integer> ids);

    void save(Coffee coffee);

    void delete(Integer id);
}
