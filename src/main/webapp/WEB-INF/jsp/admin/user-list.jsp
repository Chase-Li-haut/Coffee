<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>用户管理</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
</head>
<body class="admin-page">
<jsp:include page="../common/admin-nav.jsp"/>
<main class="page shell">
    <section class="card">
        <div class="card-title"><h2>用户管理</h2></div>
        <form action="${pageContext.request.contextPath}/admin/user/save" method="post">
            <input type="hidden" name="id" value="${user.id}">
            <div class="form-row">
                <div class="field">
                    <label>账号</label>
                    <input name="username" value="${user.username}" required>
                </div>
                <div class="field">
                    <label>密码</label>
                    <input type="password" name="password" placeholder="${user.id == null ? '必填' : '不改请留空'}" ${user.id == null ? 'required' : ''}>
                </div>
            </div>
            <div class="form-row">
                <div class="field">
                    <label>角色</label>
                    <select name="role">
                        <option value="USER" ${user.role == 'USER' ? 'selected' : ''}>用户</option>
                        <option value="ADMIN" ${user.role == 'ADMIN' ? 'selected' : ''}>管理员</option>
                    </select>
                </div>
                <div class="field">
                    <label>姓名</label>
                    <input name="realName" value="${user.realName}">
                </div>
            </div>
            <div class="field">
                <label>电话</label>
                <input name="phone" value="${user.phone}">
            </div>
            <button class="btn btn-save" type="submit">保存用户</button>
        </form>
    </section>
    <section class="card">
        <div class="toolbar">
            <form action="${pageContext.request.contextPath}/admin/users" method="get">
                <input name="keyword" value="${keyword}" placeholder="搜索账号、姓名、电话">
                <button class="btn secondary btn-query" type="submit">查询</button>
            </form>
        </div>
        <table>
            <tr>
                <th>ID</th>
                <th>账号</th>
                <th>角色</th>
                <th>姓名</th>
                <th>电话</th>
                <th>创建时间</th>
                <th>操作</th>
            </tr>
            <c:forEach items="${users}" var="item">
                <tr>
                    <td>${item.id}</td>
                    <td>${item.username}</td>
                    <td><span class="badge">${item.role}</span></td>
                    <td>${item.realName}</td>
                    <td>${item.phone}</td>
                    <td><fmt:formatDate value="${item.createdAt}" pattern="yyyy-MM-dd HH:mm"/></td>
                    <td class="actions">
                        <a class="btn secondary btn-edit" href="${pageContext.request.contextPath}/admin/user/edit/${item.id}">编辑</a>
                        <a class="btn danger btn-delete" href="${pageContext.request.contextPath}/admin/user/delete/${item.id}" onclick="return confirm('确认删除？')">删除</a>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </section>
</main>
</body>
</html>
