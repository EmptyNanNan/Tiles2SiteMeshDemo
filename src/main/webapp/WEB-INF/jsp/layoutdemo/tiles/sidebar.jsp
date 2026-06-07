<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="tiles" uri="http://tiles.apache.org/tags-tiles" %>
<tiles:useAttribute name="sidebarLinks" classname="java.util.List"/>
<section class="demo-side-section">
    <span class="demo-kicker">Tiles attribute</span>
    <h2>侧栏来自 XML</h2>
    <ul>
        <c:forEach var="link" items="${sidebarLinks}">
            <li>${link}</li>
        </c:forEach>
    </ul>
</section>
<section class="demo-side-section">
    <span class="demo-kicker">Tiles preparer</span>
    <p>${tilesPreparedMessage}</p>
</section>
