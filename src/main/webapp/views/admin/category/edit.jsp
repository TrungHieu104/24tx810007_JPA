<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix = "c" uri = "jakarta.tags.core"%>

<div class="container mt-4">
    <h3>Chỉnh sửa danh mục</h3>
    <hr>
    <div class="row">
        <div class="col-md-6">
             <!-- Đường dẫn action đã được sửa -->
            <c:url value="/admin/category/update" var="updateURL"></c:url>
            <form role="form" action="${updateURL}" method="post" enctype="multipart/form-data">
                <input name="id" value="${category.id}" type="hidden">
                <div class="mb-3">
                    <label class="form-label">Tên danh mục:</label> 
                    <input type="text" class="form-control" value="${category.name}" name="name" />
                </div>
                 <div class="mb-3">
                    <label class="form-label">Mã danh mục:</label> 
                    <input type="text" class="form-control" value="${category.code}" name="code" />
                </div>
                <div class="mb-3">
                    <c:url value="${item.images}" var="imgUrl"></c:url>
                    <p>Ảnh hiện tại:</p>
                    <img class="img-thumbnail" width="150px" src="${imgUrl}" alt="Category Image"> 
                    <label class="form-label mt-2">Chọn ảnh mới (nếu muốn thay đổi)</label> 
                    <input type="file" class="form-control" name="images" />
                </div>
                <div class="mb-3">
                    <label class="form-label">Trạng thái</label>
                    <select class="form-select" name="status">
                        <option value="1" ${category.status == 1 ? 'selected' : ''}>Hoạt động</option>
                        <option value="0" ${category.status == 0 ? 'selected' : ''}>Khóa</option>
                    </select>
                </div>
                <button type="submit" class="btn btn-warning">Cập nhật</button>
                <a href="<c:url value='/admin/category'/>" class="btn btn-secondary">Quay lại</a>
            </form>
        </div>
    </div>
</div>

