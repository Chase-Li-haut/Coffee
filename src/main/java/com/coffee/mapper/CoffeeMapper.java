package com.coffee.mapper;

import com.coffee.entity.Coffee;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface CoffeeMapper {
    Coffee findById(@Param("id") Integer id);

    List<Coffee> findAll(@Param("keyword") String keyword, @Param("categoryId") Integer categoryId);

    List<Coffee> findAvailable(@Param("keyword") String keyword, @Param("categoryId") Integer categoryId);

    List<Coffee> findHot(@Param("limit") Integer limit);

    List<Coffee> findByIds(@Param("ids") List<Integer> ids);

    int insert(Coffee coffee);

    int update(Coffee coffee);

    int delete(@Param("id") Integer id);

    int decreaseStock(@Param("id") Integer id, @Param("quantity") Integer quantity);
}
