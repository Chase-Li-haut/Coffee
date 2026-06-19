<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>咖啡管理</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body class="admin-page">
<jsp:include page="../common/admin-nav.jsp"/>
<main class="page shell">
    <section class="card">
        <div class="card-title">
            <h2>咖啡管理</h2>
            <a class="btn btn-add" href="${pageContext.request.contextPath}/admin/coffee/form">新增咖啡</a>
        </div>
        <div class="toolbar">
            <form action="${pageContext.request.contextPath}/admin/coffees" method="get">
                <input name="keyword" value="${keyword}" placeholder="搜索名称或描述">
                <select name="categoryId">
                    <option value="">全部分类</option>
                    <c:forEach items="${categories}" var="category">
                        <option value="${category.id}" ${category.id == categoryId ? 'selected' : ''}>${category.name}</option>
                    </c:forEach>
                </select>
                <button class="btn secondary btn-query" type="submit">查询</button>
            </form>
        </div>
        <table>
            <tr>
                <th>ID</th>
                <th>名称</th>
                <th>分类</th>
                <th>价格</th>
                <th>库存</th>
                <th>折扣策略</th>
                <th>状态</th>
                <th>操作</th>
            </tr>
            <c:forEach items="${coffees}" var="coffee">
                <tr>
                    <td>${coffee.id}</td>
                    <td>${coffee.name}</td>
                    <td>${coffee.categoryName}</td>
                    <td>￥${coffee.price}</td>
                    <td>${coffee.stock}</td>
                    <td>${empty coffee.strategyName ? '无' : coffee.strategyName}</td>
                    <td><span class="badge">${coffee.status == 1 ? '上架' : '下架'}</span></td>
                    <td class="actions">
                        <a class="btn secondary btn-edit" href="${pageContext.request.contextPath}/admin/coffee/form?id=${coffee.id}">编辑</a>
                        <a class="btn danger btn-delete" href="${pageContext.request.contextPath}/admin/coffee/delete/${coffee.id}" onclick="return confirm('确认删除？')">删除</a>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </section>
</main>
</body>
</html>
