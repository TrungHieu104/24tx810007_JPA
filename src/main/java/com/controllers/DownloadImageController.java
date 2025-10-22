package com.controllers;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;

import org.apache.commons.io.IOUtils;

import com.util.Constant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@SuppressWarnings("serial")
@WebServlet(urlPatterns = "/image")
public class DownloadImageController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String relativePath = req.getParameter("fname");
        
        if (relativePath == null || relativePath.isEmpty()) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing file name.");
            return;
        }
        
        // Thay thế các dấu gạch chéo trong URL bằng dấu phân cách của hệ điều hành
        // Điều này đảm bảo code chạy đúng trên cả Windows, macOS và Linux
        String safeRelativePath = relativePath.replace('/', File.separatorChar).replace('\\', File.separatorChar);
        
        // Sử dụng constructor new File(parent, child) để nối đường dẫn một cách an toàn
        File file = new File(Constant.DIR, safeRelativePath);
        
        resp.setContentType("image/jpeg");
        if (file.exists()) {
            IOUtils.copy(new FileInputStream(file), resp.getOutputStream());
        } else {
            // (Tùy chọn) Gửi một ảnh mặc định nếu file không tồn tại
            // resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
}

