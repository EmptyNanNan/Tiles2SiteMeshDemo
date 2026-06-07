<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<nav class="demo-menu">
    <c:forEach var="item" items="${navItems}">
        <a class="${item.key == activeMenu ? 'active' : ''}" href="${item.url}">${item.label}</a>
    </c:forEach>
    <a href="../tiles/products">切到 Tiles 版</a>
</nav>
