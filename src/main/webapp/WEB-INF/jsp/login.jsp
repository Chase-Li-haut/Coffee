<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>咖啡点单登录</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
<div class="login-wrap">
    <div class="login-card">
        <h1>咖啡点单系统</h1>
        <p class="muted">管理员与用户分角色登录，支持折扣策略和协同过滤推荐。</p>
        <c:if test="${not empty error}"><div class="error">${error}</div></c:if>
        <c:if test="${not empty message}"><div class="message">${message}</div></c:if>
        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="field">
                <label>账号</label>
                <input name="username" required>
            </div>
            <div class="field">
                <label>密码</label>
                <input type="password" name="password" required>
            </div>
            <div class="field">
                <label>身份</label>
                <select name="role">
                    <option value="USER">用户</option>
                    <option value="ADMIN">管理员</option>
                </select>
            </div>
            <button class="btn full" type="submit">登录</button>
        </form>
        <p class="muted">没有用户账号？<a href="${pageContext.request.contextPath}/register">立即注册</a></p>
        <p class="muted">精选咖啡 · 即刻下单 · 享受每一杯温度</p>
    </div>
</div>
</body>
</html>
