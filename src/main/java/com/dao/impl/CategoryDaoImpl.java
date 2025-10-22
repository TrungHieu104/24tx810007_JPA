package com.dao.impl;

import java.util.List;

import com.configs.JPAConfig;
import com.dao.ICategoryDao;
import com.entity.Category;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.Query;
import jakarta.persistence.TypedQuery;

public class CategoryDaoImpl extends AbstractEntityDao<Category> implements ICategoryDao {

    public CategoryDaoImpl() {
        super(Category.class);
    }
    
    // Bổ sung phương thức còn thiếu từ interface ICategoryDao
    @Override
    public void delete(int cateid) throws Exception {
        super.delete(cateid);
    }
    
    // Bổ sung phương thức còn thiếu từ interface ICategoryDao
    @Override
    public Category findById(int categoryId) {
        return super.findById(categoryId);
    }

    @Override
    public List<Category> findAll(int page, int pagesize) {
        EntityManager enma = JPAConfig.getEntityManager();
        try {
            TypedQuery<Category> query = enma.createNamedQuery("Category.findAll", Category.class);
            query.setFirstResult(page * pagesize);
            query.setMaxResults(pagesize);
            return query.getResultList();
        } finally {
            enma.close();
        }
    }

    @Override
    public List<Category> findByCategoryname(String catname) {
        EntityManager enma = JPAConfig.getEntityManager();
        try {
            String jpql = "SELECT c FROM Category c WHERE c.name LIKE :catname";
            TypedQuery<Category> query = enma.createQuery(jpql, Category.class);
            query.setParameter("catname", "%" + catname + "%");
            return query.getResultList();
        } finally {
            enma.close();
        }
    }

    @Override
    public int count() {
        EntityManager enma = JPAConfig.getEntityManager();
        try {
            String jpql = "SELECT count(c) FROM Category c";
            Query query = enma.createQuery(jpql);
            return ((Long) query.getSingleResult()).intValue();
        } finally {
            enma.close();
        }
    }
}

