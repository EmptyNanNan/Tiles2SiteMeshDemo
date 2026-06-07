# Tiles To SiteMesh Comparison Demo Design

## Goal

Build one small SpringMVC + JSP demo with two equivalent routes:

- `/mvc/tiles/products`
- `/mvc/sitemesh/products`

Both routes show the same product dashboard data. The only meaningful difference is the view assembly mechanism: Tiles definitions versus SiteMesh decorators.

## Scope

The demo is added to the existing Maven WAR project. Existing Struts1 and basic SpringMVC examples remain unchanged.

## Tiles Side

The Tiles route returns a Tiles definition name. The definition demonstrates:

- base definition inheritance
- template, body, header, menu, sidebar, footer, title, pageCss, pageScript, breadcrumb, and pageTools attributes
- list attributes
- nested attribute insertion
- `tiles:insertAttribute`
- `tiles:getAsString`
- `tiles:useAttribute`
- `tiles:putAttribute` inside JSP
- a Spring-managed Tiles preparer that adds shared model data

## SiteMesh Side

The SiteMesh route returns a normal JSP view name. SiteMesh decorates the rendered HTML after SpringMVC and JSP finish rendering.

The SiteMesh side demonstrates:

- URL-based decoration with `/WEB-INF/sitemesh3.xml`
- a decorator JSP with `sitemesh:write` for `title`, `head`, and `body`
- shared header, menu, sidebar, and footer through `jsp:include`
- SpringMVC `Model` attributes for data that Tiles attributes previously carried
- page-level CSS and script contributed from the content JSP head

## Comparison Rule

Tiles is treated as a server-side view composition framework. SiteMesh is treated as a response decoration framework.

Therefore, Tiles attributes that contain business data move to SpringMVC `Model`. Tiles attributes that contain layout fragments move to decorator includes or ordinary JSP includes.

