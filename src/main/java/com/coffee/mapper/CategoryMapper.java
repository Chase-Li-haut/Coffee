package com.coffee.mapper;

import com.coffee.entity.Category;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface CategoryMapper {
    Category findById(@Param("id") Integer id);

    List<Category> findAll();

    int insert(Category category);

    int update(Category category);

    int delete(@Param("id") Integer id);
}
