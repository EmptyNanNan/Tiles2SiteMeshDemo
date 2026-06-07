<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="tiles" uri="http://tiles.apache.org/tags-tiles" %>
<div class="demo-inline-note">
    <span class="demo-kicker">tiles:insertDefinition + tiles:putAttribute</span>
    <h3><tiles:getAsString name="noteTitle"/></h3>
    <p><tiles:getAsString name="noteBody"/></p>
</div>
