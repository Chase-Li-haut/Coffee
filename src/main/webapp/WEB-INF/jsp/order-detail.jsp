<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>订单详情</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body class="${sessionScope.loginUser.role == 'USER' ? 'user-page' : 'admin-page'}">
<c:choose>
    <c:when test="${sessionScope.loginUser.role == 'ADMIN'}"><jsp:include page="common/admin-nav.jsp"/></c:when>
    <c:otherwise><jsp:include page="common/user-nav.jsp"/></c:otherwise>
</c:choose>
<main class="page shell">
    <section class="card">
        <div class="card-title">
            <h2>订单详情</h2>
            <a class="btn secondary" href="${pageContext.request.contextPath}${backUrl}">返回</a>
        </div>
        <p>订单号：${order.orderNo}</p>
        <p>用户：${order.username} ${order.phone}</p>
        <p>状态：<span class="badge">${order.status}</span></p>
        <p>下单时间：<fmt:formatDate value="${order.createdAt}" pattern="yyyy-MM-dd HH:mm:ss"/></p>
        <table>
            <tr>
                <th>咖啡</th>
                <th>单价</th>
                <th>数量</th>
                <th>原价</th>
                <th>优惠</th>
                <th>实付</th>
            </tr>
            <c:forEach items="${order.items}" var="item">
                <tr>
                    <td>${item.coffeeName}</td>
                    <td>￥${item.originalPrice}</td>
                    <td>${item.quantity}</td>
                    <td>￥${item.originalAmount}</td>
                    <td>￥${item.discountAmount}</td>
                    <td>￥${item.actualAmount}</td>
                </tr>
            </c:forEach>
        </table>
        <div class="total-box" style="margin-top:18px">
            <div>原价<br><strong>￥${order.totalAmount}</strong></div>
            <div>优惠<br><strong>￥${order.discountAmount}</strong></div>
            <div>实付<br><strong>￥${order.payAmount}</strong></div>
        </div>
    </section>
</main>
</body>
</html>
