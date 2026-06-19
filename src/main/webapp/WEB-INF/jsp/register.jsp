<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>用户注册</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body>
<div class="login-wrap">
    <div class="login-card">
        <h1>注册用户</h1>
        <c:if test="${not empty error}"><div class="error">${error}</div></c:if>
        <form action="${pageContext.request.contextPath}/register" method="post">
            <div class="field">
                <label>账号</label>
                <input name="username" required>
            </div>
            <div class="field">
                <label>密码</label>
                <input type="password" name="password" required>
            </div>
            <div class="field">
                <label>姓名</label>
                <input name="realName">
            </div>
            <div class="field">
                <label>电话</label>
                <input name="phone">
            </div>
            <button class="btn full" type="submit">注册</button>
        </form>
        <p class="muted"><a href="${pageContext.request.contextPath}/login">返回登录</a></p>
    </div>
</div>
</body>
</html>
