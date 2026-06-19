<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>我的订单</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body class="user-page">
<jsp:include page="../common/user-nav.jsp"/>
<main class="page shell">
    <section class="card">
        <div class="card-title"><h2>我的订单</h2></div>
        <table>
            <tr>
                <th>订单号</th>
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
                    <td>￥${order.totalAmount}</td>
                    <td>￥${order.discountAmount}</td>
                    <td>￥${order.payAmount}</td>
                    <td><span class="badge">${order.status}</span></td>
                    <td><fmt:formatDate value="${order.createdAt}" pattern="yyyy-MM-dd HH:mm"/></td>
                    <td><a class="btn secondary btn-detail" href="${pageContext.request.contextPath}/user/order/${order.id}">详情</a></td>
                </tr>
            </c:forEach>
        </table>
    </section>
</main>
</body>
</html>
