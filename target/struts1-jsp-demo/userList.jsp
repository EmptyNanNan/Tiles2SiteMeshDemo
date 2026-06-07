<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>用户列表</title>
    <style>
        body {
            font-family: Arial, "Microsoft YaHei", sans-serif;
            margin: 40px;
            background: #f5f7fb;
            color: #20242a;
        }

        main {
            width: 480px;
            padding: 24px;
            background: #ffffff;
            border: 1px solid #dde3ee;
            border-radius: 8px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 12px;
        }

        th, td {
            padding: 10px 14px;
            text-align: left;
            border-bottom: 1px solid #e5e7eb;
        }

        th {
            background: #f1f5f9;
            font-weight: bold;
        }

        tr:hover {
            background: #f8fafc;
        }

        .nav {
            margin-top: 16px;
            font-size: 14px;
        }

        a {
            color: #2563eb;
        }
    </style>
</head>
<body>
<main>
    <h1>已注册用户</h1>

    <table>
        <thead>
        <tr>
            <th>#</th>
            <th>用户名</th>
        </tr>
        </thead>
        <tbody>
        <%--
            userList 来自 UserListAction：
            request.setAttribute("userList", userService.getAllUsers());
            用 JSTL <c:forEach> 遍历集合并显示。
        --%>
        <c:forEach var="user" items="${userList}" varStatus="status">
            <tr>
                <td>${status.index + 1}</td>
                <td>${user.username}</td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <p class="nav">
        <a href="${pageContext.request.contextPath}/index.jsp">返回登录</a> |
        <a href="${pageContext.request.contextPath}/register.jsp">注册新用户</a>
    </p>
</main>
</body>
</html>
