<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>咖啡表单</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body class="admin-page">
<jsp:include page="../common/admin-nav.jsp"/>
<main class="page shell">
    <section class="card">
        <div class="card-title"><h2>${coffee.id == null ? '新增咖啡' : '编辑咖啡'}</h2></div>
        <form action="${pageContext.request.contextPath}/admin/coffee/save" method="post">
            <input type="hidden" name="id" value="${coffee.id}">
            <div class="form-row">
                <div class="field">
                    <label>名称</label>
                    <input name="name" value="${coffee.name}" required>
                </div>
                <div class="field">
                    <label>分类</label>
                    <select name="categoryId" required>
                        <c:forEach items="${categories}" var="category">
                            <option value="${category.id}" ${category.id == coffee.categoryId ? 'selected' : ''}>${category.name}</option>
                        </c:forEach>
                    </select>
                </div>
            </div>
            <div class="form-row">
                <div class="field">
                    <label>价格</label>
                    <input type="number" step="0.01" min="0" name="price" value="${coffee.price}" required>
                </div>
                <div class="field">
                    <label>库存</label>
                    <input type="number" min="0" name="stock" value="${coffee.stock}" required>
                </div>
            </div>
            <div class="form-row">
                <div class="field">
                    <label>折扣策略</label>
                    <select name="strategyId">
                        <option value="">无折扣</option>
                        <c:forEach items="${strategies}" var="strategy">
                            <option value="${strategy.id}" ${strategy.id == coffee.strategyId ? 'selected' : ''}>${strategy.name}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="field">
                    <label>状态</label>
                    <select name="status">
                        <option value="1" ${coffee.status == 1 ? 'selected' : ''}>上架</option>
                        <option value="0" ${coffee.status == 0 ? 'selected' : ''}>下架</option>
                    </select>
                </div>
            </div>
            <div class="field">
                <label>图片地址</label>
                <input name="imageUrl" value="${coffee.imageUrl}" placeholder="可填 /static/img/xxx.jpg 或外链">
            </div>
            <div class="field">
                <label>描述</label>
                <textarea name="description">${coffee.description}</textarea>
            </div>
            <div class="actions">
                <button class="btn btn-save" type="submit">保存</button>
                <a class="btn secondary btn-back" href="${pageContext.request.contextPath}/admin/coffees">返回</a>
            </div>
        </form>
    </section>
</main>
</body>
</html>
