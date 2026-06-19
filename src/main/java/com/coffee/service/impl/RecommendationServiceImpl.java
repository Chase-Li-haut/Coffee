package com.coffee.service.impl;

import com.coffee.entity.Coffee;
import com.coffee.entity.UserCoffeeStat;
import com.coffee.mapper.CoffeeMapper;
import com.coffee.mapper.OrderItemMapper;
import com.coffee.service.RecommendationService;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

@Service
public class RecommendationServiceImpl implements RecommendationService {
    @Resource
    private OrderItemMapper orderItemMapper;
    @Resource
    private CoffeeMapper coffeeMapper;

    @Override
    public List<Coffee> recommendForUser(Integer userId, int limit) {
        if (userId == null) {
            return coffeeMapper.findHot(limit);
        }
        List<UserCoffeeStat> stats = orderItemMapper.findUserCoffeeStats();
        Map<Integer, Map<Integer, Integer>> matrix = buildMatrix(stats);
        Map<Integer, Integer> current = matrix.get(userId);
        if (current == null || current.isEmpty()) {
            return coffeeMapper.findHot(limit);
        }

        Map<Integer, Double> scores = new HashMap<Integer, Double>();
        for (Map.Entry<Integer, Map<Integer, Integer>> entry : matrix.entrySet()) {
            if (entry.getKey().equals(userId)) {
                continue;
            }
            double similarity = cosine(current, entry.getValue());
            if (similarity <= 0) {
                continue;
            }
            for (Map.Entry<Integer, Integer> coffeeEntry : entry.getValue().entrySet()) {
                if (current.containsKey(coffeeEntry.getKey())) {
                    continue;
                }
                double score = similarity * coffeeEntry.getValue();
                Double oldScore = scores.get(coffeeEntry.getKey());
                scores.put(coffeeEntry.getKey(), oldScore == null ? score : oldScore + score);
            }
        }

        List<Integer> ids = topCoffeeIds(scores, limit);
        if (ids.isEmpty()) {
            return coffeeMapper.findHot(limit);
        }
        List<Coffee> coffees = coffeeMapper.findByIds(ids);
        return sortByIds(coffees, ids);
    }

    private Map<Integer, Map<Integer, Integer>> buildMatrix(List<UserCoffeeStat> stats) {
        Map<Integer, Map<Integer, Integer>> matrix = new HashMap<Integer, Map<Integer, Integer>>();
        for (UserCoffeeStat stat : stats) {
            Map<Integer, Integer> userVector = matrix.get(stat.getUserId());
            if (userVector == null) {
                userVector = new HashMap<Integer, Integer>();
                matrix.put(stat.getUserId(), userVector);
            }
            userVector.put(stat.getCoffeeId(), stat.getQuantity());
        }
        return matrix;
    }

    private double cosine(Map<Integer, Integer> left, Map<Integer, Integer> right) {
        Set<Integer> union = new HashSet<Integer>();
        union.addAll(left.keySet());
        union.addAll(right.keySet());

        double dot = 0;
        double leftNorm = 0;
        double rightNorm = 0;
        for (Integer coffeeId : union) {
            int l = value(left, coffeeId);
            int r = value(right, coffeeId);
            dot += l * r;
            leftNorm += l * l;
            rightNorm += r * r;
        }
        if (leftNorm == 0 || rightNorm == 0) {
            return 0;
        }
        return dot / (Math.sqrt(leftNorm) * Math.sqrt(rightNorm));
    }

    private int value(Map<Integer, Integer> map, Integer key) {
        Integer value = map.get(key);
        return value == null ? 0 : value;
    }

    private List<Integer> topCoffeeIds(Map<Integer, Double> scores, int limit) {
        List<Map.Entry<Integer, Double>> entries = new ArrayList<Map.Entry<Integer, Double>>(scores.entrySet());
        Collections.sort(entries, new Comparator<Map.Entry<Integer, Double>>() {
            @Override
            public int compare(Map.Entry<Integer, Double> o1, Map.Entry<Integer, Double> o2) {
                return o2.getValue().compareTo(o1.getValue());
            }
        });
        List<Integer> ids = new ArrayList<Integer>();
        for (int i = 0; i < entries.size() && i < limit; i++) {
            ids.add(entries.get(i).getKey());
        }
        return ids;
    }

    private List<Coffee> sortByIds(List<Coffee> coffees, List<Integer> ids) {
        Map<Integer, Coffee> map = new LinkedHashMap<Integer, Coffee>();
        for (Coffee coffee : coffees) {
            map.put(coffee.getId(), coffee);
        }
        List<Coffee> sorted = new ArrayList<Coffee>();
        for (Integer id : ids) {
            Coffee coffee = map.get(id);
            if (coffee != null) {
                sorted.add(coffee);
            }
        }
        return sorted;
    }
}
