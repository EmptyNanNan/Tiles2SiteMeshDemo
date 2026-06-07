<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="tiles" uri="http://tiles.apache.org/tags-tiles" %>
<div class="demo-panel-head">
    <div>
        <span class="demo-kicker">tiles:getAsString</span>
        <h2><tiles:getAsString name="sectionTitle"/></h2>
    </div>
    <span class="demo-badge">业务数据来自 SpringMVC Model</span>
</div>
<jsp:include page="/WEB-INF/jsp/layoutdemo/common/product-table.jsp"/>

<tiles:insertDefinition name="tiles.inline.note">
    <tiles:putAttribute name="noteTitle" value="JSP 中用 tiles:putAttribute 覆盖的标题"/>
    <tiles:putAttribute name="noteBody" value="这说明 Tiles 除了 XML，也能在 JSP 标签中临时覆盖 tile 属性。"/>
</tiles:insertDefinition>
