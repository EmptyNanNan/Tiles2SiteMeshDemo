<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>登录失败</title>
    <style>
        body {
            font-family: Arial, "Microsoft YaHei", sans-serif;
            margin: 40px;
            background: #fff7f7;
            color: #4a1f1f;
        }

        main {
            width: 420px;
            padding: 24px;
            background: #ffffff;
            border: 1px solid #efb4b4;
            border-radius: 8px;
        }

        a {
            color: #b91c1c;
        }
    </style>
</head>
<body>
<main>
    <h1>登录失败</h1>

    <%--
        message 来自 LoginAction：
        request.setAttribute("message", "用户名或密码错误...");
    --%>
    <p>${errorMessage}</p>

    <p>
        <a href="${pageContext.request.contextPath}/index.jsp">返回重新登录</a> |
        <a href="${pageContext.request.contextPath}/register.jsp">注册新账号</a>
    </p>
</main>
</body>
</html>
