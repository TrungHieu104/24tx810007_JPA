<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix = "c" uri = "jakarta.tags.core"%>

<div class="container-fluid mt-4">
    <div class="row">
        <div class="col-md-4">
            <h4>Quản lý danh mục</h4>
            <hr>
            <form action="#" method="post" enctype="multipart/form-data">
                <input type="hidden" name="id" value="${category.id}" />
                <div class="mb-3">
                    <label for="name" class="form-label">Tên danh mục:</label> 
                    <input type="text" class="form-control" name="name" id="name" value="${category.name}" />
                </div>
                <div class="mb-3">
                    <label for="code" class="form-label">Mã danh mục:</label> 
                    <input type="text" class="form-control" name="code" value="${category.code}" id="code" />
                </div>
                <div class="mb-3">
                    <label for="images" class="form-label">Hình ảnh:</label> 
                    <input type="file" class="form-control" name="images" id="images"/>
                </div>
                <div class="mb-3">
                    <label class="form-label">Trạng thái:</label><br>
                    <div class="form-check form-check-inline">
                        <input id="statuson" class="form-check-input" type="radio" name="status" ${category.status != 0 ? 'checked':''} value="1">
                        <label for="statuson" class="form-check-label">Hoạt động</label>
                    </div>
                    <div class="form-check form-check-inline">
                        <input id="statusoff" class="form-check-input" type="radio" name="status" ${category.status == 0 ? 'checked':''} value="0">
                        <label for="statusoff" class="form-check-label">Khóa</label>
                    </div>
                </div>
                <hr>
                <div class="form-group">
                    <!-- Đường dẫn formaction đã được sửa -->
                    <button class="btn btn-primary" formaction="<c:url value="/admin/category/create"/>">Thêm</button>
                    <button class="btn btn-warning" formaction="<c:url value="/admin/category/update"/>">Sửa</button>
                </div>
            </form>
        </div>
        <div class="col-md-8">
            <h4>Danh sách</h4>
            <hr>
             <c:if test="${not empty message}">
                <div class="alert alert-success">${message}</div>
            </c:if>
            <c:if test="${not empty error}">
                <div class="alert alert-danger">${error}</div>
            </c:if>
            <table class="table table-striped table-bordered table-hover">
                <thead>
                    <tr>
                        <th>Ảnh</th>
                        <th>Tên danh mục</th>
                        <th>Code</th>
                        <th>Trạng thái</th>
                        <th>Hành động</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="item" items="${categorys}">
                        <tr>
                            <td>
                                <c:url value="${item.images}" var="imgUrl"></c:url>
                                <img width="80px" class="img-thumbnail" src="${imgUrl}">
                            </td>
                            <td>${item.name}</td>
                            <td>${item.code}</td>
                            <td>
                                <c:if test="${item.status == 1}">
                                    <span class="badge bg-success">Hoạt động</span>
                                </c:if> 
                                <c:if test="${item.status == 0}">
                                    <span class="badge bg-warning">Khóa</span>
                                </c:if>
                            </td>
                            <td>
                                <!-- Đường dẫn href đã được sửa -->
                                <a href="<c:url value='/admin/category/edit?id=${item.id}'/>" class="btn btn-sm btn-primary">Sửa</a>
                                <a href="<c:url value='/admin/category/delete?id=${item.id}'/>" class="btn btn-sm btn-danger">Xóa</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

