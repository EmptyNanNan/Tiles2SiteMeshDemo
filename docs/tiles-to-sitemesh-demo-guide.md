# Tiles 到 SiteMesh 对照 Demo 说明

这个 Demo 用同一个“商品看板”业务页面展示两种实现：

- Tiles 版：`/mvc/tiles/products`
- SiteMesh 版：`/mvc/sitemesh/products`

两边使用同一个 `LayoutDemoService`，业务数据完全一样。区别只在“页面如何套布局”。

## 1. Controller 返回值的变化

Tiles 版返回的是 Tiles definition 名称：

```java
return "tiles.products.dashboard";
```

SpringMVC 交给 `TilesViewResolver`，再去读 `WEB-INF/tiles/tiles-defs.xml`。

SiteMesh 版返回的是普通 JSP 视图：

```java
return "WEB-INF/jsp/layoutdemo/sitemesh/products";
```

JSP 先渲染 HTML，之后 SiteMesh filter 再把它套进 decorator。

## 2. XML 配置的变化

Tiles 的核心配置在：

```text
src/main/webapp/WEB-INF/tiles/tiles-defs.xml
```

里面定义 `template`、`extends`、`preparer`、`put-attribute`、`put-list-attribute`，以及 `body/header/menu/sidebar/footer/title` 等布局属性。

SiteMesh 的核心配置在：

```text
src/main/webapp/WEB-INF/sitemesh3.xml
```

里面只定义 URL 到 decorator 的映射：

```xml
<mapping path="/mvc/sitemesh/*"
         decorator="/WEB-INF/jsp/layoutdemo/sitemesh/decorator.jsp"/>
```

这说明 SiteMesh 不接管 controller 的 view name，也不维护一套页面 definition。

## 3. Tiles attribute 怎么迁

| Tiles 中的内容 | SiteMesh 迁移后 |
|---|---|
| `body` | 当前普通 JSP 的 `<body>` 内容 |
| `title` | 当前 JSP 的 `<title>`，或 SpringMVC `Model` |
| 页面 CSS/JS | 当前 JSP 的 `<head>`，由 `<sitemesh:write property="head"/>` 合并 |
| `header/menu/sidebar/footer` | decorator 中的 `jsp:include` |
| `breadcrumb` | SpringMVC `Model`，JSP 自己渲染 |
| `put-list-attribute` | 业务数据放进 `Model`；布局固定数据放 decorator/include |
| `ViewPreparer` | `HandlerInterceptor`、`@ControllerAdvice`、公共 service，或 controller 统一方法 |

最重要的一点：

> SiteMesh 替代的是 Tiles 的“布局套壳”能力，不替代 Tiles 的任意属性传递能力。

## 4. JSP 标签对照

Tiles layout 中有：

```jsp
<tiles:getAsString name="title"/>
<tiles:insertAttribute name="header"/>
<tiles:insertAttribute name="menu"/>
<tiles:insertAttribute name="sidebar"/>
<tiles:insertAttribute name="body"/>
<tiles:insertAttribute name="footer"/>
<tiles:useAttribute name="layoutSteps" classname="java.util.List"/>
```

SiteMesh decorator 中变成：

```jsp
<sitemesh:write property="title"/>
<sitemesh:write property="head"/>
<sitemesh:write property="body"/>
<jsp:include page="/WEB-INF/jsp/layoutdemo/common/header.jsp"/>
<jsp:include page="/WEB-INF/jsp/layoutdemo/common/menu.jsp"/>
<jsp:include page="/WEB-INF/jsp/layoutdemo/common/sidebar.jsp"/>
<jsp:include page="/WEB-INF/jsp/layoutdemo/common/footer.jsp"/>
```

SiteMesh 3 官方最小 decorator 示例也是 `title/head/body` 这三个核心属性。

## 5. 建议迁移顺序

1. 先把 Tiles definition 列出来，分清哪些是布局片段，哪些是业务数据。
2. 把业务数据统一改到 SpringMVC `Model`。
3. 把公共布局片段迁到 SiteMesh decorator 或 `jsp:include`。
4. controller 从返回 Tiles definition 改为返回普通 JSP view name。
5. 按 URL 小范围启用 SiteMesh，避免和 Tiles 双重套壳。
6. 每迁完一组页面，就删除对应 Tiles definition 和 JSP 中的 Tiles 标签。

## 6. Demo 文件地图

Java：

```text
src/main/java/com/example/strutsdemo/service4mvc/LayoutDemoService.java
src/main/java/com/example/strutsdemo/web/controller/LayoutDemoController.java
src/main/java/com/example/strutsdemo/web/tiles/ProductDashboardTilesPreparer.java
```

Tiles：

```text
src/main/webapp/WEB-INF/tiles/tiles-defs.xml
src/main/webapp/WEB-INF/jsp/layoutdemo/tiles/layout.jsp
src/main/webapp/WEB-INF/jsp/layoutdemo/tiles/products.jsp
```

SiteMesh：

```text
src/main/webapp/WEB-INF/sitemesh3.xml
src/main/webapp/WEB-INF/jsp/layoutdemo/sitemesh/decorator.jsp
src/main/webapp/WEB-INF/jsp/layoutdemo/sitemesh/products.jsp
```

共用 JSP 片段：

```text
src/main/webapp/WEB-INF/jsp/layoutdemo/common/
```

