<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>管理员首页</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body class="admin-page">
<jsp:include page="../common/admin-nav.jsp"/>
<main class="page shell">
    <section class="hero">
        <div class="hero-card">
            <h1>咖啡点单后台</h1>
            <p>管理咖啡、分类、折扣策略、用户和订单。折扣策略在下单时实时计算，推荐数据来自历史订单。</p>
            <div class="stat-grid">
                <div class="stat"><strong>${coffees.size()}</strong>热门咖啡</div>
                <div class="stat"><strong>${orders.size()}</strong>订单总数</div>
           <div class="stat"><strong>6月18日</strong>2026年</div>
            </div>
        </div>
        <div class="card">
            <h3>功能说明</h3>
            <p class="muted">管理员：增删查改、策略配置、订单处理。</p>
            <p class="muted">用户：浏览点单、购物车、订单历史、协同过滤推荐。</p>
        </div>
    </section>
    <section class="card">
        <div class="card-title"><h2>最近订单</h2><a class="btn secondary" href="${pageContext.request.contextPath}/admin/orders">查看全部</a></div>
        <table>
            <tr>
                <th>订单号</th>
                <th>用户</th>
                <th>金额</th>
                <th>状态</th>
                <th>时间</th>
            </tr>
            <c:forEach items="${orders}" var="order" end="7">
                <tr>
                    <td>${order.orderNo}</td>
                    <td>${order.username}</td>
                    <td>￥${order.payAmount}</td>
                    <td><span class="badge">${order.status}</span></td>
                    <td><fmt:formatDate value="${order.createdAt}" pattern="yyyy-MM-dd HH:mm"/></td>
                </tr>
            </c:forEach>
        </table>
    </section>
</main>
</body>
</html>
