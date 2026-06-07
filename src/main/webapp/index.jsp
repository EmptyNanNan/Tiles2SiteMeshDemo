<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>JSP + Struts1 登录 Demo</title>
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
            background: #2563eb;
            color: #ffffff;
            cursor: pointer;
        }

        .hint {
            margin-top: 16px;
            color: #596579;
            font-size: 14px;
        }
    </style>
</head>
<body>
<main>
    <h1>登录 Demo</h1>

    <%--
        action="login.do" 会提交到 Struts1。
        web.xml 负责把 *.do 请求交给 ActionServlet；
        struts-config.xml 再把 /login 映射到 LoginAction。
    --%>
    <form action="${pageContext.request.contextPath}/mvc/login" method="post">
        <label for="username">用户名</label>

        <%--
            name="username" 必须和 LoginForm 里的 username 属性对应。
            Struts1 会自动调用 LoginForm#setUsername(...)。
        --%>
        <input id="username" name="username" type="text" value="admin">

        <label for="password">密码</label>

        <%--
            name="password" 必须和 LoginForm 里的 password 属性对应。
            Struts1 会自动调用 LoginForm#setPassword(...)。
        --%>
        <input id="password" name="password" type="password" value="123456">

        <button type="submit">登录</button>
    </form>

    <p class="hint">
        测试账号：admin / 123456<br>
        <a href="${pageContext.request.contextPath}/register.jsp">注册新账号</a> |
        <a href="${pageContext.request.contextPath}/mvc/userList">查看用户列表</a>
    </p>
</main>
</body>
</html>
