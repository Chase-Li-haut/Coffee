package com.coffee.service;

import com.coffee.entity.Coffee;

import java.util.List;

public interface RecommendationService {
    List<Coffee> recommendForUser(Integer userId, int limit);
}
