package com.service;

import com.entity.User;

public interface IUserService {
    void insert(User user);
    User findById(String username);
}
