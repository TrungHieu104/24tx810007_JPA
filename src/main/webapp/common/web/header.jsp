<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<nav class="navbar navbar-expand-lg bg-primary" data-bs-theme="dark">
  <div class="container-fluid">
    <a class="navbar-brand" href="<c:url value='/home'/>">VIDEO PLATFORM</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarColor01" aria-controls="navbarColor01" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarColor01">
      <ul class="navbar-nav me-auto">
        <li class="nav-item">
          <a class="nav-link active" href="<c:url value='/home'/>">Trang chủ
            <span class="visually-hidden">(current)</span>
          </a>
        </li>
      </ul>
      
      <ul class="navbar-nav ms-auto">
        <c:choose>
            <c:when test="${sessionScope.account == null}">
                <li class="nav-item">
                    <a class="nav-link" href="<c:url value='/login'/>">Đăng nhập</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="<c:url value='/register'/>">Đăng ký</a>
                </li>
            </c:when>
            <c:otherwise>
                <li class="nav-item dropdown">
                  <a class="nav-link dropdown-toggle" data-bs-toggle="dropdown" href="#" role="button" aria-haspopup="true" aria-expanded="false">Chào, ${sessionScope.account.fullname}</a>
                  <div class="dropdown-menu dropdown-menu-end">
                    <a class="dropdown-item" href="#">Tài khoản của tôi</a>
                    <div class="dropdown-divider"></div>
                    <a class="dropdown-item" href="<c:url value='/logout'/>">Đăng xuất</a>
                  </div>
                </li>
            </c:otherwise>
        </c:choose>
      </ul>
      
    </div>
  </div>
</nav>

