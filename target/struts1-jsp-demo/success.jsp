<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>登录成功</title>
    <style>
        body {
            font-family: Arial, "Microsoft YaHei", sans-serif;
            margin: 40px;
            background: #f3faf6;
            color: #173b25;
        }

        main {
            width: 420px;
            padding: 24px;
            background: #ffffff;
            border: 1px solid #b8dfc5;
            border-radius: 8px;
        }

        a {
            color: #166534;
        }
    </style>
</head>
<body>
<main>
    <h1>登录成功</h1>

    <%--
        username 来自 LoginAction：
        request.setAttribute("username", loginForm.getUsername());
        JSP 里可以用 ${username} 读取 request 作用域里的值。
    --%>
    <p>欢迎你，${username}。</p>

    <p>
        <a href="${pageContext.request.contextPath}/index.jsp">返回首页</a> |
        <a href="${pageContext.request.contextPath}/mvc/userList">查看用户列表</a>
    </p>
</main>
</body>
</html>
