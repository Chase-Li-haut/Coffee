<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>咖啡点单</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body class="user-page">

<jsp:include page="../common/user-nav.jsp"/>

<main class="page shell">

<section style="
     position: relative;
     background: linear-gradient(120deg, #ffffff, #fff9f0);
     padding: 60px 20px;
     margin-bottom: 20px;
     border-radius: 16px;
     text-align: center;
     box-shadow: 0 6px 18px rgba(160,120,80,0.1);
     overflow: hidden;
 ">
    <!-- 左上角浅咖圆形装饰，和页面左上角图形呼应 -->
    <div style="
        position: absolute;
        top: -70px;
        left: -70px;
        width: 150px;
        height: 150px;
        border-radius: 50%;
        background: #f7e8d3;
        opacity: 0.6;
        z-index: 1;
    "></div>
     <p style="
         position: relative;
         z-index: 2;
         font-size: 28px;
         color: #6d503a;
         margin: 0;
         letter-spacing: 1px;
     ">
         精选咖啡 · 即刻下单 · 享受每一杯温度
     </p>
 </section>

    <!-- ⭐ 猜你喜欢 -->
    <section class="card">

        <div class="card-title">
            <h2>猜你喜欢</h2>
            <span class="badge">协同过滤</span>
        </div>

        <div class="grid">

            <c:forEach items="${recommendations}" var="coffee">

                <div class="coffee-card">

                    <!-- 图片 -->
                    <div class="coffee-art">
                        <img src="${pageContext.request.contextPath}${coffee.imageUrl}"
                             alt="${coffee.name}">
                    </div>

                    <div class="coffee-body">
                        <h3>${coffee.name}</h3>
                        <p class="muted">${coffee.categoryName}</p>

                        <div class="price">￥${coffee.price}</div>

                        <form action="${pageContext.request.contextPath}/user/cart/add"
                              method="post">

                            <input type="hidden"
                                   name="coffeeId"
                                   value="${coffee.id}">

                            <input type="hidden"
                                   name="quantity"
                                   value="1">

                            <button class="btn full btn-cart"
                                    type="submit">
                                加入购物车
                            </button>

                        </form>
                    </div>

                </div>

            </c:forEach>

        </div>

    </section>

    <!-- ☕ 咖啡菜单 -->
    <section class="card">

        <div class="card-title">
            <h2>咖啡菜单</h2>
        </div>

        <!-- 筛选 -->
        <div class="toolbar">

            <form action="${pageContext.request.contextPath}/user/home"
                  method="get">

                <input name="keyword"
                       value="${keyword}"
                       placeholder="搜索咖啡">

                <select name="categoryId">

                    <option value="">全部分类</option>

                    <c:forEach items="${categories}" var="category">
                        <option value="${category.id}"
                                ${category.id == categoryId ? 'selected' : ''}>
                            ${category.name}
                        </option>
                    </c:forEach>

                </select>

                <button class="btn secondary btn-filter"
                        type="submit">
                    筛选
                </button>

            </form>

        </div>

        <!-- 商品列表 -->
        <div class="grid">

            <c:forEach items="${coffees}" var="coffee">

                <div class="coffee-card">

                    <!-- 图片 -->
                    <div class="coffee-art">
                        <img src="${pageContext.request.contextPath}${coffee.imageUrl}"
                             alt="${coffee.name}">
                    </div>

                    <div class="coffee-body">

                        <h3>${coffee.name}</h3>

                        <p class="muted">${coffee.description}</p>

                        <p>
                            <span class="badge">${coffee.categoryName}</span>
                            <span class="badge">
                                ${empty coffee.strategyName ? '无折扣' : coffee.strategyName}
                            </span>
                        </p>

                        <div class="price">￥${coffee.price}</div>

                        <p class="muted">库存：${coffee.stock}</p>

                        <form action="${pageContext.request.contextPath}/user/cart/add"
                              method="post">

                            <input type="hidden"
                                   name="coffeeId"
                                   value="${coffee.id}">

                            <div class="field">
                                <input type="number"
                                       name="quantity"
                                       value="1"
                                       min="1"
                                       max="${coffee.stock}">
                            </div>

                            <button class="btn full btn-cart"
                                    type="submit">
                                加入购物车
                            </button>

                        </form>

                    </div>

                </div>

            </c:forEach>

        </div>

    </section>

</main>

</body>
</html>