<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>订单管理</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body class="admin-page">
<jsp:include page="../common/admin-nav.jsp"/>
<main class="page shell">
    <section class="card">
        <div class="card-title"><h2>订单管理</h2></div>
        <div class="toolbar">
            <form action="${pageContext.request.contextPath}/admin/orders" method="get">
                <input name="keyword" value="${keyword}" placeholder="搜索订单号、用户、电话">
                <button class="btn secondary btn-query" type="submit">查询</button>
            </form>
        </div>
        <table>
            <tr>
                <th>订单号</th>
                <th>用户</th>
                <th>原价</th>
                <th>优惠</th>
                <th>实付</th>
                <th>状态</th>
                <th>时间</th>
                <th>操作</th>
            </tr>
            <c:forEach items="${orders}" var="order">
                <tr>
                    <td>${order.orderNo}</td>
                    <td>${order.username}</td>
                    <td>￥${order.totalAmount}</td>
                    <td>￥${order.discountAmount}</td>
                    <td>￥${order.payAmount}</td>
                    <td><span class="badge">${order.status}</span></td>
                    <td><fmt:formatDate value="${order.createdAt}" pattern="yyyy-MM-dd HH:mm"/></td>
                    <td class="actions">
                        <a class="btn secondary btn-detail" href="${pageContext.request.contextPath}/admin/order/${order.id}">详情</a>
                        <form action="${pageContext.request.contextPath}/admin/order/status" method="post">
                            <input type="hidden" name="id" value="${order.id}">
                            <select name="status">
                                <option value="PAID" ${order.status == 'PAID' ? 'selected' : ''}>已支付</option>
                                <option value="FINISHED" ${order.status == 'FINISHED' ? 'selected' : ''}>已完成</option>
                                <option value="CANCELLED" ${order.status == 'CANCELLED' ? 'selected' : ''}>已取消</option>
                            </select>
                            <button class="btn btn-save" type="submit">更新</button>
                        </form>
                        <a class="btn danger btn-delete" href="${pageContext.request.contextPath}/admin/order/delete/${order.id}" onclick="return confirm('确认删除？')">删除</a>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </section>
</main>
</body>
</html>
