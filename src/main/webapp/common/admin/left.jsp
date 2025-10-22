<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<div class="list-group">
  <a href="#" class="list-group-item list-group-item-action active" aria-current="true">
    Dashboard
  </a>
  <!-- Sửa lại đường link -->
  <a href="<c:url value='/admin/video'/>" class="list-group-item list-group-item-action">Quản lý Videos</a>
  <!-- Sửa lại đường link -->
  <a href="<c:url value='/admin/category'/>" class="list-group-item list-group-item-action">Quản lý Categories</a>
  <a href="#" class="list-group-item list-group-item-action">Quản lý Users</a>
  <a class="list-group-item list-group-item-action disabled">Báo cáo & Thống kê</a>
</div>

