package com.controllers.admin;

import java.io.File;
import java.io.IOException;
import java.util.List;

import org.apache.commons.beanutils.BeanUtils;

import com.entity.Category;
import com.service.ICategoryService;
import com.service.impl.CategoryServiceImpl;
import com.util.Constant;
import com.util.UploadUtils;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@MultipartConfig
@WebServlet(urlPatterns = { 
    "/admin/category", 
    "/admin/category/create", 
    "/admin/category/update",
    "/admin/category/edit", 
    "/admin/category/delete", 
    "/admin/category/reset" 
})
public class CategoryController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ICategoryService categoryService = new CategoryServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String url = request.getRequestURL().toString();

        if (url.contains("edit")) {
            edit(request);
        } else if (url.contains("delete")) {
            delete(request);
            request.setAttribute("category", new Category());
        } else if (url.contains("reset")) {
            request.setAttribute("category", new Category());
        }

        findAll(request);
        request.getRequestDispatcher("/views/admin/category/list.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String url = request.getRequestURL().toString();

        if (url.contains("create")) {
            insert(request);
        } else if (url.contains("update")) {
            update(request);
        }

        findAll(request);
        request.getRequestDispatcher("/views/admin/category/list.jsp").forward(request, response);
    }

    private void insert(HttpServletRequest request) throws ServletException, IOException {
        try {
            request.setCharacterEncoding("UTF-8");
            Category category = new Category();
            BeanUtils.populate(category, request.getParameterMap());

            String fileName = category.getCode() + System.currentTimeMillis();
            String imagePath = UploadUtils.processUpload("images", request, "category", fileName);
            category.setImages(imagePath);

            categoryService.insert(category);
            request.setAttribute("message", "Đã thêm danh mục thành công!");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi khi thêm danh mục: " + e.getMessage());
        }
    }


    private void update(HttpServletRequest request) throws ServletException, IOException {
        try {
            request.setCharacterEncoding("UTF-8");
            Category category = new Category();
            BeanUtils.populate(category, request.getParameterMap());

            Category oldCate = categoryService.findById(category.getId());

            if (request.getPart("images").getSize() == 0) {
                category.setImages(oldCate.getImages());
            } else {
                // Xóa ảnh cũ trong thư mục uploads/category
                if (oldCate.getImages() != null && !oldCate.getImages().isEmpty()) {
                    String oldPath = request.getServletContext().getRealPath(oldCate.getImages());
                    File oldFile = new File(oldPath);
                    if (oldFile.exists()) {
                        oldFile.delete();
                    }
                }

                String fileName = category.getCode() + System.currentTimeMillis();
                String imagePath = UploadUtils.processUpload("images", request, "category", fileName);
                category.setImages(imagePath);
            }

            categoryService.update(category);
            request.setAttribute("message", "Cập nhật danh mục thành công!");
            request.setAttribute("category", category);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi khi cập nhật: " + e.getMessage());
        }
    }


    private void findAll(HttpServletRequest request) {
        try {
            List<Category> list = categoryService.findAll();
            request.setAttribute("categorys", list);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi khi tải danh sách: " + e.getMessage());
        }
    }

    private void edit(HttpServletRequest request) {
        try {
            String categoryId = request.getParameter("id");
            Category category = categoryService.findById(Integer.parseInt(categoryId));
            request.setAttribute("category", category);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi khi tải danh mục: " + e.getMessage());
        }
    }

    private void delete(HttpServletRequest request) {
        try {
            String categoryId = request.getParameter("id");
            categoryService.delete(Integer.parseInt(categoryId));
            request.setAttribute("message", "Xóa danh mục thành công!");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi khi xóa danh mục: " + e.getMessage());
        }
    }
}
