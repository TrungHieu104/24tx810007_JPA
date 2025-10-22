<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<div class="container mt-4">
    <h3>
        <c:if test="${empty video.videoId}">Thêm Video Mới</c:if>
        <c:if test="${not empty video.videoId}">Chỉnh Sửa Video</c:if>
    </h3>
    <hr>

    <c:url value="/admin/video/${empty video.videoId ? 'create' : 'update'}" var="formAction" />
    <form action="${formAction}" method="post" enctype="multipart/form-data">
        <div class="row">
            <div class="col-md-6">

                <div class="mb-3">
                    <label for="videoId" class="form-label">Video ID</label>
                    <input type="text" class="form-control" id="videoId" name="videoId"
                           value="${video.videoId}" ${not empty video.videoId ? 'readonly' : ''} required>
                </div>

                <div class="mb-3">
                    <label for="title" class="form-label">Tiêu đề</label>
                    <input type="text" class="form-control" id="title" name="title"
                           value="${video.title}" required>
                </div>

                <div class="mb-3">
                    <label for="views" class="form-label">Lượt xem</label>
                    <input type="number" class="form-control" id="views" name="views"
                           value="${video.views}" required>
                </div>

                <div class="mb-3">
                    <label for="categoryId" class="form-label">Danh mục</label>
                    <select class="form-select" id="categoryId" name="categoryId" required>
                        <c:forEach items="${categories}" var="cat">
                            <option value="${cat.id}" ${video.category.id == cat.id ? 'selected' : ''}>${cat.name}</option>
                        </c:forEach>
                    </select>
                </div>

                <div class="mb-3">
                    <label class="form-label">Trạng thái:</label><br>
                    <div class="form-check form-check-inline">
                        <input class="form-check-input" type="radio" name="active" id="active_true" value="true"
                               ${video.active ? 'checked' : ''}>
                        <label class="form-check-label" for="active_true">Hoạt động</label>
                    </div>
                    <div class="form-check form-check-inline">
                        <input class="form-check-input" type="radio" name="active" id="active_false" value="false"
                               ${!video.active ? 'checked' : ''}>
                        <label class="form-check-label" for="active_false">Khóa</label>
                    </div>
                </div>

                <div class="mb-3">
                    <label for="poster" class="form-label">Poster</label>
                    <input class="form-control" type="file" id="poster" name="poster">

                    <c:if test="${not empty video.poster}">
                        <p class="mt-2">Ảnh hiện tại:</p>
                        <img src="<c:url value='${video.poster}'/>" class="img-thumbnail" width="150px" alt="Poster">
                    </c:if>
                </div>

                <div class="mb-3">
                    <label for="description" class="form-label">Mô tả</label>
                    <textarea class="form-control" id="description" name="description" rows="3">${video.description}</textarea>
                </div>

                <button type="submit" class="btn btn-primary">
                    ${empty video.videoId ? 'Thêm' : 'Cập nhật'}
                </button>
                <a href="<c:url value='/admin/video'/>" class="btn btn-secondary">Quay lại</a>

            </div>
        </div>
    </form>
</div>
