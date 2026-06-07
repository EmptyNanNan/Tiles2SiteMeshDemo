<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${pageTitle} - SiteMesh</title>
    <style>
        .sitemesh-note { color: #3b5266; }
    </style>
    <script>
        window.layoutDemo = { engine: "sitemesh", view: "WEB-INF/jsp/layoutdemo/sitemesh/products.jsp" };
    </script>
</head>
<body>
<div class="demo-breadcrumb">
    <strong>${breadcrumb}</strong>
    <span>普通 JSP 先输出完整 HTML，SiteMesh 再抽取 title/head/body。</span>
</div>

<section class="demo-panel">
    <div class="demo-panel-head">
        <div>
            <span class="demo-kicker">SpringMVC Model</span>
            <h2>业务数据不再放在布局框架属性里</h2>
        </div>
        <span class="demo-badge">view: layoutdemo/sitemesh/products</span>
    </div>
    <jsp:include page="/WEB-INF/jsp/layoutdemo/common/product-table.jsp"/>
</section>

<section class="demo-panel demo-panel-muted">
    <span class="demo-kicker">SiteMesh decoration</span>
    <h2>替换关系</h2>
    <p class="sitemesh-note">Tiles 的 body attribute 变成当前 JSP 的 body；Tiles 的 header/menu/sidebar/footer 变成 decorator 中的 include。</p>
</section>
</body>
</html>
