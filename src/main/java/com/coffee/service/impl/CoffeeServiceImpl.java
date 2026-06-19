package com.coffee.service.impl;

import com.coffee.entity.Coffee;
import com.coffee.mapper.CoffeeMapper;
import com.coffee.service.CoffeeService;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.Collections;
import java.util.List;

@Service
public class CoffeeServiceImpl implements CoffeeService {
    @Resource
    private CoffeeMapper coffeeMapper;

    @Override
    public Coffee findById(Integer id) {
        return coffeeMapper.findById(id);
    }

    @Override
    public List<Coffee> findAll(String keyword, Integer categoryId) {
        return coffeeMapper.findAll(keyword, categoryId);
    }

    @Override
    public List<Coffee> findAvailable(String keyword, Integer categoryId) {
        return coffeeMapper.findAvailable(keyword, categoryId);
    }

    @Override
    public List<Coffee> findHot(Integer limit) {
        return coffeeMapper.findHot(limit == null ? 6 : limit);
    }

    @Override
    public List<Coffee> findByIds(List<Integer> ids) {
        if (ids == null || ids.isEmpty()) {
            return Collections.emptyList();
        }
        return coffeeMapper.findByIds(ids);
    }

    @Override
    public void save(Coffee coffee) {
        if (coffee.getStatus() == null) {
            coffee.setStatus(1);
        }
        if (coffee.getId() == null) {
            coffeeMapper.insert(coffee);
        } else {
            coffeeMapper.update(coffee);
        }
    }

    @Override
    public void delete(Integer id) {
        coffeeMapper.delete(id);
    }
}
