package com.util;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

import org.apache.commons.io.FilenameUtils;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.Part;

public class UploadUtils {

    public static String processUpload(String fieldName, HttpServletRequest req, String folderName, String storeFilename)
            throws IOException, ServletException {

        Part filePart = req.getPart(fieldName);
        if (filePart == null || filePart.getSize() == 0) {
            return "";
        }

        String originalFilename = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
        String extension = FilenameUtils.getExtension(originalFilename);

        if (storeFilename == null || storeFilename.isEmpty()) {
            storeFilename = System.currentTimeMillis() + "." + extension;
        } else if (extension != null && !extension.isEmpty()) {
            storeFilename = storeFilename + "." + extension;
        }

        // realPath trỏ đúng đến thư mục trong webapp
        String realPath = req.getServletContext().getRealPath("/uploads/" + folderName);
        Path uploadPath = Paths.get(realPath);

        if (!Files.exists(uploadPath)) {
            Files.createDirectories(uploadPath);
        }

        Path finalPath = uploadPath.resolve(storeFilename);
        filePart.write(finalPath.toString());

        System.out.println("File uploaded inside project: " + finalPath);
        System.out.println("URL: " + req.getContextPath() + "/uploads/" + folderName + "/" + storeFilename);

        return "/uploads/" + folderName + "/" + storeFilename;
    }
}
