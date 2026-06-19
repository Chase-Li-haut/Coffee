package com.coffee.service;

import com.coffee.entity.User;

import java.util.List;

public interface UserService {
    User login(String username, String password, String role);

    User findById(Integer id);

    User findByUsername(String username);

    List<User> findAll(String keyword);

    void save(User user);

    void delete(Integer id);
}
