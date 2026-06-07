<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="tiles" uri="http://tiles.apache.org/tags-tiles" %>
<tiles:useAttribute name="layoutSteps" classname="java.util.List"/>
<tiles:useAttribute name="tileBreadcrumbs" classname="java.util.List" ignore="true"/>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><tiles:getAsString name="title"/> - Tiles Demo</title>
    <tiles:insertAttribute name="pageCss"/>
</head>
<body class="demo-page demo-page-tiles">
<div class="demo-shell">
    <tiles:insertAttribute name="header"/>
    <tiles:insertAttribute name="menu"/>

    <div class="demo-layout">
        <aside class="demo-sidebar">
            <tiles:insertAttribute name="sidebar"/>
        </aside>

        <main class="demo-main">
            <div class="demo-breadcrumb">
                <strong><tiles:getAsString name="breadcrumbText"/></strong>
                <span>
                    <c:forEach var="item" items="${tileBreadcrumbs}" varStatus="status">
                        ${item}<c:if test="${!status.last}"> / </c:if>
                    </c:forEach>
                </span>
            </div>

            <section class="demo-panel">
                <div class="demo-panel-head">
                    <div>
                        <span class="demo-kicker">Tiles body attribute</span>
                        <h2>由 layout.jsp 插入的 body</h2>
                    </div>
                    <span class="demo-badge">definition: tiles.products.dashboard</span>
                </div>

                <tiles:insertAttribute name="body" flush="true"/>
            </section>

            <section class="demo-panel demo-panel-muted">
                <span class="demo-kicker">Tiles list attribute</span>
                <h2>布局组装流程</h2>
                <ol class="demo-steps">
                    <c:forEach var="step" items="${layoutSteps}">
                        <li>${step}</li>
                    </c:forEach>
                </ol>
            </section>
        </main>
    </div>

    <tiles:insertAttribute name="footer"/>
</div>
<tiles:insertAttribute name="pageScript"/>
</body>
</html>
