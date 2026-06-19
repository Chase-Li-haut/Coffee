<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>购物车</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body class="user-page">
<jsp:include page="../common/user-nav.jsp"/>
<main class="page shell">
    <section class="card">
        <div class="card-title"><h2>购物车</h2><span class="badge">策略打折实时计算</span></div>
        <c:if test="${not empty error}"><div class="error">${error}</div></c:if>
        <table>
            <tr>
                <th>咖啡</th>
                <th>单价</th>
                <th>数量</th>
                <th>策略</th>
                <th>原价</th>
                <th>优惠</th>
                <th>实付</th>
                <th>操作</th>
            </tr>
            <c:forEach items="${totals.items}" var="item">
                <tr>
                    <td>${item.coffee.name}</td>
                    <td>￥${item.coffee.price}</td>
                    <td>
                        <form action="${pageContext.request.contextPath}/user/cart/update" method="post" class="actions">
                            <input type="hidden" name="coffeeId" value="${item.coffee.id}">
                            <input type="number" name="quantity" value="${item.quantity}" min="0" style="width:90px">
                            <button class="btn secondary btn-update" type="submit">更新</button>
                        </form>
                    </td>
                    <td>${item.strategyName}</td>
                    <td>￥${item.originalAmount}</td>
                    <td>￥${item.discountAmount}</td>
                    <td>￥${item.actualAmount}</td>
                    <td><a class="btn danger btn-remove" href="${pageContext.request.contextPath}/user/cart/remove/${item.coffee.id}">移除</a></td>
                </tr>
            </c:forEach>
        </table>
        <div class="total-box" style="margin-top:18px">
            <div>原价合计<br><strong>￥${totals.totalAmount}</strong></div>
            <div>优惠合计<br><strong>￥${totals.discountAmount}</strong></div>
            <div>应付金额<br><strong>￥${totals.payAmount}</strong></div>
        </div>
        <div class="actions" style="margin-top:18px">
            <form action="${pageContext.request.contextPath}/user/order/create" method="post">
                <button class="btn btn-order" type="submit" ${empty totals.items ? 'disabled' : ''}>提交订单</button>
            </form>
            <a class="btn secondary btn-shop" href="${pageContext.request.contextPath}/user/home">继续点单</a>
        </div>
    </section>
</main>
</body>
</html>
