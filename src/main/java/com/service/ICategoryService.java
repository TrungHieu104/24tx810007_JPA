package com.service;

import java.util.List;

import com.entity.Category;

public interface ICategoryService {
    void insert(Category category);
    void update(Category category);
    void delete(int cateid) throws Exception;
    Category findById(int cateid);
    List<Category> findAll();
    List<Category> findAll(int page, int pagesize);
    List<Category> findByCategoryname(String catname);
    int count();
}
