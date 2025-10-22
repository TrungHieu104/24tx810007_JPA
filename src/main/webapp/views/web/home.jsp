<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<div class="container mt-4">
    <h4>Videos nổi bật</h4>
    <hr/>
    <div class="row">
        <c:forEach items="${videos}" var="p">
            <div class="col-md-4 mb-4">
                <div class="card">
                     <!-- Sửa lại đường dẫn từ "videos/" thành "video/" -->
                    <c:url value="/image?fname=video/${not empty p.poster ? p.poster : 'default.png'}" var="imgUrl"></c:url>
                    <img src="${imgUrl}" class="card-img-top" alt="${p.title}" style="height: 200px; object-fit: cover;">
                    <div class="card-body">
                        <h5 class="card-title">${p.title}</h5>
                        <p class="card-text">
                            <small class="text-muted">Danh mục: ${p.category.name}</small><br>
                            <small class="text-muted">Lượt xem: ${p.views}</small>
                        </p>
                        <a href="#" class="btn btn-primary">Xem video</a>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>

    <h4 class="mt-5">Danh mục</h4>
    <hr/>
     <div class="row">
        <c:forEach var="item" items="${categorys}">
             <div class="col-md-3 mb-3">
                <c:url value="/image?fname=category/${not empty item.images ? item.images : 'default.png'}" var="imgUrl"></c:url>
                <div class="card bg-dark text-white text-center">
                    <img src="${imgUrl}" class="card-img" alt="${item.name}" style="height: 100px; object-fit: cover; filter: brightness(0.5);">
                    <div class="card-img-overlay d-flex align-items-center justify-content-center">
                        <h5 class="card-title">${item.name}</h5>
                    </div>
                </div>
             </div>
        </c:forEach>
    </div>
</div>

