package com.dao;

import java.util.List;

import com.entity.Category;

public interface ICategoryDao {
    void insert(Category category);
    void update(Category category);
    void delete(int cateid) throws Exception;
    Category findById(int categoryId);
    List<Category> findAll();
    List<Category> findAll(int page, int pagesize);
    List<Category> findByCategoryname(String catname);
    int count();
}
