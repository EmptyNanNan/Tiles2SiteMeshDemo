<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="tiles" uri="http://tiles.apache.org/tags-tiles" %>
<header class="demo-header">
    <div>
        <span class="demo-kicker"><tiles:getAsString name="layoutName"/></span>
        <h1><tiles:getAsString name="title"/></h1>
        <p>这个页面由 Tiles definition 决定 template、body、header、menu、sidebar 和 footer。</p>
    </div>
    <div class="demo-tools">
        <c:forEach var="tool" items="${pageTools}">
            <a href="${tool.url}">${tool.label}</a>
        </c:forEach>
    </div>
</header>
