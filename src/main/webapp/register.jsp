<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>用户注册</title>
    <style>
        body {
            font-family: Arial, "Microsoft YaHei", sans-serif;
            margin: 40px;
            background: #f5f7fb;
            color: #20242a;
        }

        main {
            width: 420px;
            padding: 24px;
            background: #ffffff;
            border: 1px solid #dde3ee;
            border-radius: 8px;
        }

        label {
            display: block;
            margin-top: 14px;
            font-weight: bold;
        }

        input {
            width: 100%;
            box-sizing: border-box;
            margin-top: 6px;
            padding: 10px;
            border: 1px solid #b8c2d1;
            border-radius: 4px;
        }

        button {
            margin-top: 18px;
            padding: 10px 16px;
            border: 0;
            border-radius: 4px;
            background: #16a34a;
            color: #ffffff;
            cursor: pointer;
        }

        .error {
            margin-top: 12px;
            padding: 10px;
            background: #fef2f2;
            border: 1px solid #efb4b4;
            border-radius: 4px;
            color: #b91c1c;
            font-size: 14px;
        }

        .hint {
            margin-top: 16px;
            color: #596579;
            font-size: 14px;
        }

        a {
            color: #2563eb;
        }
    </style>
</head>
<body>
<main>
    <h1>用户注册</h1>

    <%-- 校验错误或业务错误（由 RegisterAction 设置） --%>
    <% if (request.getAttribute("errorMessage") != null) { %>
    <div class="error">${errorMessage}</div>
    <% } %>

    <%--
        action="register.do" 提交到 Struts1。
        web.xml 把 *.do 交给 ActionServlet；
        struts-config.xml 把 /register 映射到 RegisterAction。
    --%>
    <form action="${pageContext.request.contextPath}/mvc/register" method="post">
        <label for="username">用户名</label>
        <input id="username" name="username" type="text">

        <label for="password">密码</label>
        <input id="password" name="password" type="password">

        <label for="confirmPassword">确认密码</label>
        <input id="confirmPassword" name="confirmPassword" type="password">

        <button type="submit">注册</button>
    </form>

    <p class="hint">
        <a href="${pageContext.request.contextPath}/index.jsp">返回登录</a> |
        <a href="${pageContext.request.contextPath}/mvc/userList">查看用户列表</a>
    </p>
</main>
</body>
</html>
