<%@ page pageEncoding="utf-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Quản Lý Người Dùng (User CRUD)</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet"
          crossorigin="anonymous">

    <style>
        /* Tùy chỉnh để bảng không quá rộng */
        .table-container {
            max-width: 900px;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <div class="container mt-5">
        <h1 class="text-primary mb-4">👨‍💼 Quản Lý Người Dùng</h1>

        <c:if test="${not empty message}">
            <div class="alert alert-info" role="alert">
                ${message}
            </div>
        </c:if>

        <div class="card mb-4">
            <div class="card-header bg-light">
                <h5 class="mb-0">Thông tin User</h5>
            </div>
            <div class="card-body">
                <c:url var="url" value="${pageContext.request.contextPath}/user/crud" />

                <form method="post" class="needs-validation" novalidate>
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label for="id" class="form-label">ID:</label>
                            <input name="id" id="id" class="form-control" value="${user.id}"
                                   ${not empty user.id ? 'readonly' : ''} required>
                            <div class="invalid-feedback">Vui lòng nhập ID.</div>
                        </div>

                        <div class="col-md-6">
                            <label for="password" class="form-label">Mật khẩu:</label>
                            <input name="password" id="password" type="password" class="form-control" value="${user.password}" required>
                        </div>

                        <div class="col-md-6">
                            <label for="fullname" class="form-label">Họ và Tên:</label>
                            <input name="fullname" id="fullname" class="form-control" value="${user.fullname}" required>
                        </div>

                        <div class="col-md-6">
                            <label for="email" class="form-label">Email:</label>
                            <input name="email" id="email" type="email" class="form-control" value="${user.email}" required>
                        </div>

                        <div class="col-12">
                            <label class="form-label d-block">Vai trò:</label>
                            <div class="form-check form-check-inline">
                                <input name="admin" type="radio" value="true" class="form-check-input" id="roleAdmin" ${user.admin?'checked':''}>
                                <label class="form-check-label" for="roleAdmin">Admin</label>
                            </div>
                            <div class="form-check form-check-inline">
                                <input name="admin" type="radio" value="false" class="form-check-input" id="roleUser" ${!user.admin?'checked':''}>
                                <label class="form-check-label" for="roleUser">User</label>
                            </div>
                        </div>
                    </div>

                    <hr class="my-4">
                    <div class="d-flex justify-content-start gap-2">
                        <button type="submit" formaction="${pageContext.request.contextPath}/user/crud/create" class="btn btn-success">
                            Tạo mới
                        </button>
                        <button type="submit" formaction="${pageContext.request.contextPath}/user/crud/update" class="btn btn-warning text-white">
                            Cập nhật
                        </button>
                        <button type="submit" formaction="${pageContext.request.contextPath}/user/crud/delete" class="btn btn-danger">
                            Xóa
                        </button>
                        <button type="submit" formaction="${pageContext.request.contextPath}/user/crud/reset" class="btn btn-secondary">
                            Reset Form
                        </button>
                    </div>
                </form>
            </div>
        </div>

        <h2 class="mt-5 mb-3">Danh sách Người dùng</h2>
        <div class="table-container">
            <table class="table table-striped table-hover table-bordered">
                <thead class="table-dark">
                    <tr>
                        <th>Id</th>
                        <th>Mật khẩu</th>
                        <th>Họ và Tên</th>
                        <th>Email</th>
                        <th>Vai trò</th>
                        <th>Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="u" items="${users}">
                        <tr>
                            <td>${u.id}</td>
                            <td>${u.password}</td>
                            <td>${u.fullname}</td>
                            <td>${u.email}</td>
                            <td><span class="badge ${u.admin?'bg-danger':'bg-success'}">${u.admin?'ADMIN':'USER'}</span></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/user/crud/edit/${u.id}" class="btn btn-sm btn-info text-white">
                                    Edit
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
            crossorigin="anonymous"></script>

    <script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>
</body>
</html>