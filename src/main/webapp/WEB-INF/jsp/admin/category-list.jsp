<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>分类管理</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body class="admin-page">
<jsp:include page="../common/admin-nav.jsp"/>
<main class="page shell">
    <section class="card">
        <div class="card-title"><h2>分类管理</h2></div>
        <form action="${pageContext.request.contextPath}/admin/category/save" method="post">
            <input type="hidden" name="id" value="${category.id}">
            <div class="form-row">
                <div class="field">
                    <label>分类名称</label>
                    <input name="name" value="${category.name}" required>
                </div>
                <div class="field">
                    <label>说明</label>
                    <input name="description" value="${category.description}">
                </div>
            </div>
            <button class="btn btn-save" type="submit">保存分类</button>
        </form>
    </section>
    <section class="card">
        <table>
            <tr>
                <th>ID</th>
                <th>名称</th>
                <th>说明</th>
                <th>操作</th>
            </tr>
            <c:forEach items="${categories}" var="item">
                <tr>
                    <td>${item.id}</td>
                    <td>${item.name}</td>
                    <td>${item.description}</td>
                    <td class="actions">
                        <a class="btn secondary btn-edit" href="${pageContext.request.contextPath}/admin/category/edit/${item.id}">编辑</a>
                        <a class="btn danger btn-delete" href="${pageContext.request.contextPath}/admin/category/delete/${item.id}" onclick="return confirm('确认删除？')">删除</a>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </section>
</main>
</body>
</html>
