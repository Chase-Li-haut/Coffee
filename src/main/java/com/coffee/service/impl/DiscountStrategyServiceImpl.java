package com.coffee.service.impl;

import com.coffee.entity.DiscountStrategy;
import com.coffee.mapper.DiscountStrategyMapper;
import com.coffee.service.DiscountStrategyService;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.List;

@Service
public class DiscountStrategyServiceImpl implements DiscountStrategyService {
    @Resource
    private DiscountStrategyMapper strategyMapper;

    @Override
    public DiscountStrategy findById(Integer id) {
        return strategyMapper.findById(id);
    }

    @Override
    public List<DiscountStrategy> findAll() {
        return strategyMapper.findAll();
    }

    @Override
    public List<DiscountStrategy> findEnabled() {
        return strategyMapper.findEnabled();
    }

    @Override
    public void save(DiscountStrategy strategy) {
        if (strategy.getEnabled() == null) {
            strategy.setEnabled(Boolean.TRUE);
        }
        if (strategy.getId() == null) {
            strategyMapper.insert(strategy);
        } else {
            strategyMapper.update(strategy);
        }
    }

    @Override
    public void delete(Integer id) {
        strategyMapper.delete(id);
    }
}
