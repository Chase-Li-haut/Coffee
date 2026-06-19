package com.coffee.service;

import com.coffee.entity.Category;

import java.util.List;

public interface CategoryService {
    Category findById(Integer id);

    List<Category> findAll();

    void save(Category category);

    void delete(Integer id);
}
