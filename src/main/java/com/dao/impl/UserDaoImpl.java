package com.dao.impl;

import com.dao.IUserDao;
import com.entity.User;

public class UserDaoImpl extends AbstractEntityDao<User> implements IUserDao {
    public UserDaoImpl() {
        super(User.class);
    }

    
    @Override
    public User findById(String username) {
        return super.findById(username);
    }
}

