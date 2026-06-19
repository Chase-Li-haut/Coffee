<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>折扣策略</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body class="admin-page">
<jsp:include page="../common/admin-nav.jsp"/>
<main class="page shell">
    <section class="card">
        <div class="card-title">
            <h2>折扣策略</h2>
            <span class="badge">PERCENT / FULL_REDUCTION / SECOND_HALF</span>
        </div>
        <form action="${pageContext.request.contextPath}/admin/strategy/save" method="post">
            <input type="hidden" name="id" value="${strategy.id}">
            <div class="form-row">
                <div class="field">
                    <label>策略名称</label>
                    <input name="name" value="${strategy.name}" required>
                </div>
                <div class="field">
                    <label>策略类型</label>
                    <select name="type" required>
                        <option value="PERCENT" ${strategy.type == 'PERCENT' ? 'selected' : ''}>按比例折扣</option>
                        <option value="FULL_REDUCTION" ${strategy.type == 'FULL_REDUCTION' ? 'selected' : ''}>满减</option>
                        <option value="SECOND_HALF" ${strategy.type == 'SECOND_HALF' ? 'selected' : ''}>第二杯半价等效75折</option>
                    </select>
                </div>
            </div>
            <div class="form-row">
                <div class="field">
                    <label>折扣率</label>
                    <input type="number" step="0.01" name="discountRate" value="${strategy.discountRate}" placeholder="例如 0.80">
                </div>
                <div class="field">
                    <label>启用</label>
                    <select name="enabled">
                        <option value="true" ${strategy.enabled ? 'selected' : ''}>启用</option>
                        <option value="false" ${strategy.enabled == false ? 'selected' : ''}>停用</option>
                    </select>
                </div>
            </div>
            <div class="form-row">
                <div class="field">
                    <label>满减门槛</label>
                    <input type="number" step="0.01" name="thresholdAmount" value="${strategy.thresholdAmount}">
                </div>
                <div class="field">
                    <label>满减金额</label>
                    <input type="number" step="0.01" name="reduceAmount" value="${strategy.reduceAmount}">
                </div>
            </div>
            <div class="field">
                <label>说明</label>
                <input name="description" value="${strategy.description}">
            </div>
            <button class="btn btn-save" type="submit">保存策略</button>
        </form>
    </section>
    <section class="card">
        <table>
            <tr>
                <th>ID</th>
                <th>名称</th>
                <th>类型</th>
                <th>折扣率</th>
                <th>满减</th>
                <th>状态</th>
                <th>操作</th>
            </tr>
            <c:forEach items="${strategies}" var="item">
                <tr>
                    <td>${item.id}</td>
                    <td>${item.name}</td>
                    <td>${item.type}</td>
                    <td>${item.discountRate}</td>
                    <td>满 ${item.thresholdAmount} 减 ${item.reduceAmount}</td>
                    <td><span class="badge">${item.enabled ? '启用' : '停用'}</span></td>
                    <td class="actions">
                        <a class="btn secondary btn-edit" href="${pageContext.request.contextPath}/admin/strategy/edit/${item.id}">编辑</a>
                        <a class="btn danger btn-delete" href="${pageContext.request.contextPath}/admin/strategy/delete/${item.id}" onclick="return confirm('确认删除？')">删除</a>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </section>
</main>
</body>
</html>
