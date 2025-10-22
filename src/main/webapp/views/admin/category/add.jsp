<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix = "c" uri = "jakarta.tags.core"%>

<div class="container mt-4">
    <h3>Thêm danh mục mới</h3>
    <hr>
    <div class="row">
        <div class="col-md-6">
            <!-- Đường dẫn action đã được sửa -->
            <c:url value="/admin/category/create" var="createURL"></c:url>
            <form role="form" action="${createURL}" method="post" enctype="multipart/form-data">
                <div class="mb-3">
                    <label class="form-label">Tên danh mục:</label> 
                    <input type="text" class="form-control" name="name" required/>
                </div>
                <div class="mb-3">
                    <label class="form-label">Mã danh mục:</label> 
                    <input type="text" class="form-control" name="code" required/>
                </div>
                <div class="mb-3">
                    <label class="form-label">Ảnh đại diện</label> 
                    <input type="file" class="form-control" name="images" />
                </div>
                <button type="submit" class="btn btn-primary">Thêm</button>
                <a href="<c:url value='/admin/category'/>" class="btn btn-secondary">Quay lại</a>
            </form>
        </div>
    </div>
</div>

