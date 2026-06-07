<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>SiteMesh Demo - <sitemesh:write property="title"/></title>
    <style>
        body.demo-page { margin: 0; font-family: Arial, "Microsoft YaHei", sans-serif; color: #1f2933; background: #eef2f7; }
        .demo-shell { min-height: 100vh; }
        .demo-header { display: flex; justify-content: space-between; gap: 24px; padding: 28px 36px; color: #fff; background: #27364a; }
        .demo-header h1 { margin: 4px 0 8px; font-size: 30px; font-weight: 700; }
        .demo-header p { margin: 0; color: #d8e1ef; }
        .demo-kicker { display: inline-block; font-size: 12px; font-weight: 700; letter-spacing: .08em; text-transform: uppercase; color: #2b6cb0; }
        .demo-header .demo-kicker { color: #9ae6b4; }
        .demo-tools { display: flex; gap: 10px; align-items: flex-start; }
        .demo-tools a, .demo-menu a { color: inherit; text-decoration: none; }
        .demo-tools a { padding: 8px 12px; border: 1px solid rgba(255,255,255,.35); border-radius: 6px; }
        .demo-menu { display: flex; gap: 8px; padding: 12px 36px; background: #ffffff; border-bottom: 1px solid #d9e2ec; }
        .demo-menu a { padding: 8px 12px; border-radius: 6px; color: #32465a; }
        .demo-menu a.active { color: #fff; background: #2f855a; }
        .demo-layout { display: grid; grid-template-columns: 260px minmax(0, 1fr); gap: 20px; padding: 22px 36px; }
        .demo-sidebar, .demo-panel { background: #fff; border: 1px solid #d9e2ec; border-radius: 8px; }
        .demo-sidebar { padding: 18px; align-self: start; }
        .demo-main { display: grid; gap: 18px; }
        .demo-side-section + .demo-side-section { margin-top: 20px; padding-top: 18px; border-top: 1px solid #d9e2ec; }
        .demo-side-section h2, .demo-panel h2 { margin: 6px 0 12px; font-size: 18px; }
        .demo-side-section ul { margin: 10px 0 0 18px; padding: 0; }
        .demo-breadcrumb { display: flex; justify-content: space-between; gap: 16px; color: #52616f; }
        .demo-panel { padding: 20px; }
        .demo-panel-muted { background: #f8fafc; }
        .demo-panel-head { display: flex; justify-content: space-between; gap: 16px; align-items: flex-start; margin-bottom: 16px; }
        .demo-badge { padding: 6px 10px; border-radius: 999px; color: #21543d; background: #c6f6d5; white-space: nowrap; }
        .demo-stats { display: grid; grid-template-columns: repeat(3, 1fr); gap: 12px; margin-bottom: 16px; }
        .demo-stat { padding: 14px; border-radius: 8px; background: #edf7ff; }
        .demo-stat strong { display: block; margin-top: 6px; font-size: 24px; }
        .demo-table { width: 100%; border-collapse: collapse; }
        .demo-table th, .demo-table td { padding: 10px 12px; border-bottom: 1px solid #d9e2ec; text-align: left; }
        .demo-table th { color: #52616f; background: #f8fafc; }
        .demo-inline-note { margin-top: 16px; padding: 14px 16px; border-left: 4px solid #2f855a; background: #f0fff4; }
        .demo-inline-note h3 { margin: 6px 0 8px; font-size: 16px; }
        .demo-inline-note p { margin: 0; color: #52616f; }
        .demo-steps { margin: 0 0 0 18px; padding: 0; }
        .demo-footer { display: flex; justify-content: space-between; gap: 16px; padding: 18px 36px; color: #52616f; background: #fff; border-top: 1px solid #d9e2ec; }
        @media (max-width: 760px) {
            .demo-header, .demo-panel-head, .demo-footer { flex-direction: column; }
            .demo-layout { grid-template-columns: 1fr; padding: 16px; }
            .demo-stats { grid-template-columns: 1fr; }
        }
    </style>
    <sitemesh:write property="head"/>
</head>
<body class="demo-page demo-page-sitemesh">
<div class="demo-shell">
    <jsp:include page="/WEB-INF/jsp/layoutdemo/common/header.jsp"/>
    <jsp:include page="/WEB-INF/jsp/layoutdemo/common/menu.jsp"/>

    <div class="demo-layout">
        <aside class="demo-sidebar">
            <jsp:include page="/WEB-INF/jsp/layoutdemo/common/sidebar.jsp"/>
        </aside>
        <main class="demo-main">
            <sitemesh:write property="body"/>
        </main>
    </div>

    <jsp:include page="/WEB-INF/jsp/layoutdemo/common/footer.jsp"/>
</div>
</body>
</html>
