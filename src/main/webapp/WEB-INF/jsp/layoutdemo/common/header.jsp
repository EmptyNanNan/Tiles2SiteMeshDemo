<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<header class="demo-header">
    <div>
        <span class="demo-kicker">SiteMesh decorator</span>
        <h1>${pageTitle}</h1>
        <p>这个页面先由普通 JSP 输出 HTML，再由 SiteMesh decorator 套入统一布局。</p>
    </div>
    <div class="demo-tools">
        <c:forEach var="tool" items="${pageTools}">
            <a href="${tool.url}">${tool.label}</a>
        </c:forEach>
    </div>
</header>
