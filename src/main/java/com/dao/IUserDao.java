package com.dao;

import com.entity.User;

public interface IUserDao {
    void insert(User user);
    User findById(String username);
}
