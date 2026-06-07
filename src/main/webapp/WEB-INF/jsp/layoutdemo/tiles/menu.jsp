<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="tiles" uri="http://tiles.apache.org/tags-tiles" %>
<nav class="demo-menu">
    <c:forEach var="item" items="${navItems}">
        <a class="${item.key == activeMenu ? 'active' : ''}" href="${item.url}">${item.label}</a>
    </c:forEach>
    <a href="../sitemesh/products">切到 SiteMesh 版</a>
</nav>
