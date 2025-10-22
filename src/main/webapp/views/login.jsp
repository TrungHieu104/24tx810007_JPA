<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Đăng nhập</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootswatch@5.3.8/dist/lux/bootstrap.min.css"
	rel="stylesheet">
</head>
<body>
	<div class="container mt-5">
		<div class="row justify-content-center">
			<div class="col-md-6">
				<div class="card">
					<div class="card-header">
						<h3>Đăng nhập</h3>
					</div>
					<div class="card-body">
						<c:if test="${not empty message}">
							<div class="alert alert-danger">${message}</div>
						</c:if>
						<form action="<c:url value='/login'/>" method="post">
							<div class="mb-3">
								<label for="username" class="form-label">Tên đăng nhập</label>
								<input type="text" class="form-control" id="username" name="username" required>
							</div>
							<div class="mb-3">
								<label for="password" class="form-label">Mật khẩu</label> 
								<input type="password" class="form-control" id="password" name="password" required>
							</div>
							<button type="submit" class="btn btn-primary">Đăng nhập</button>
						</form>
					</div>
					<div class="card-footer">
						Chưa có tài khoản? <a href="<c:url value='/register'/>">Đăng ký ngay</a>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
</html>
