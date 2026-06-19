package com.coffee.mapper;

import com.coffee.entity.User;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface UserMapper {
    User findByUsername(@Param("username") String username);

    User findById(@Param("id") Integer id);

    List<User> findAll(@Param("keyword") String keyword);

    int insert(User user);

    int update(User user);

    int delete(@Param("id") Integer id);
}
