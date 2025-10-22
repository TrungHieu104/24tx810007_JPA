<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Admin Dashboard</title>
<link href="https://cdn.jsdelivr.net/npm/bootswatch@5.3.8/dist/lux/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container-fluid my-3">
		<div class="row">
			<%@ include file="/common/admin/header.jsp"%>
		</div>
		<hr>
		<div class="row">
			<div class="col-md-3">
				<%@ include file="/common/admin/left.jsp"%>
			</div>
			<div class="col-md-9">
				<sitemesh:write property="body" />
			</div>
		</div>
		<hr>
		<div class="row">
			<div class="col">
				<%@ include file="/common/footer.jsp"%>
			</div>
		</div>
	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
		crossorigin="anonymous"></script>
</body>
</html>

