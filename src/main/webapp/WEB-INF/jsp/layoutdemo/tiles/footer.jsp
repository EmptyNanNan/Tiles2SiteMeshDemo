<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="tiles" uri="http://tiles.apache.org/tags-tiles" %>
<footer class="demo-footer">
    <span>Footer is also a Tiles attribute: <tiles:getAsString name="footer"/></span>
    <span>After migration this usually becomes a jsp:include in the SiteMesh decorator.</span>
</footer>
