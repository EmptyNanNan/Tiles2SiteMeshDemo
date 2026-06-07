# Tiles SiteMesh Comparison Demo Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add a runnable SpringMVC + JSP comparison demo showing equivalent Tiles and SiteMesh pages.

**Architecture:** A shared service supplies product dashboard data. One controller exposes two routes: one returns a Tiles definition name and one returns a normal JSP view name. Tiles composes layout from XML attributes; SiteMesh decorates the rendered JSP response.

**Tech Stack:** Java 8, SpringMVC 5.3, JSP/JSTL, Apache Tiles 3.0.8, SiteMesh 3.1.1, JUnit 4.

---

### Task 1: Tests First

**Files:**
- Create: `src/test/java/com/example/strutsdemo/web/controller/LayoutDemoControllerTest.java`
- Create: `src/test/java/com/example/strutsdemo/service4mvc/LayoutDemoServiceTest.java`

- [ ] Add service tests that verify product data, navigation, tools, and dashboard summary are populated.
- [ ] Add controller tests that verify `/tiles/products` returns `tiles.products.dashboard`, `/sitemesh/products` returns `layoutdemo/sitemesh/products`, and both routes expose the same model data.
- [ ] Run the tests and confirm they fail because the service and controller do not exist yet.

### Task 2: Dependencies And View Configuration

**Files:**
- Modify: `pom.xml`
- Modify: `src/main/webapp/WEB-INF/spring-mvc.xml`
- Modify: `src/main/webapp/WEB-INF/web.xml`
- Create: `src/main/webapp/WEB-INF/tiles/tiles-defs.xml`
- Create: `src/main/webapp/WEB-INF/sitemesh3.xml`

- [ ] Add Apache Tiles 3.0.8 dependencies.
- [ ] Add SiteMesh 3.1.1 dependency.
- [ ] Add `TilesConfigurer`, `TilesViewResolver`, and JSP resolver ordering to SpringMVC.
- [ ] Add the SiteMesh filter and map it to `/mvc/sitemesh/*`.
- [ ] Add Tiles definitions for the product dashboard.
- [ ] Add SiteMesh decorator mapping for `/mvc/sitemesh/*`.

### Task 3: Shared Demo Java Code

**Files:**
- Create: `src/main/java/com/example/strutsdemo/service4mvc/LayoutDemoService.java`
- Create: `src/main/java/com/example/strutsdemo/web/controller/LayoutDemoController.java`
- Create: `src/main/java/com/example/strutsdemo/web/tiles/ProductDashboardTilesPreparer.java`

- [ ] Implement shared dashboard data in `LayoutDemoService`.
- [ ] Implement two SpringMVC routes in `LayoutDemoController`.
- [ ] Implement a Tiles preparer that adds values normally hidden inside Tiles view preparation.
- [ ] Run the tests and confirm the Java behavior passes.

### Task 4: JSP Views

**Files:**
- Create: `src/main/webapp/WEB-INF/jsp/layoutdemo/tiles/layout.jsp`
- Create: `src/main/webapp/WEB-INF/jsp/layoutdemo/tiles/header.jsp`
- Create: `src/main/webapp/WEB-INF/jsp/layoutdemo/tiles/menu.jsp`
- Create: `src/main/webapp/WEB-INF/jsp/layoutdemo/tiles/sidebar.jsp`
- Create: `src/main/webapp/WEB-INF/jsp/layoutdemo/tiles/footer.jsp`
- Create: `src/main/webapp/WEB-INF/jsp/layoutdemo/tiles/products.jsp`
- Create: `src/main/webapp/WEB-INF/jsp/layoutdemo/sitemesh/decorator.jsp`
- Create: `src/main/webapp/WEB-INF/jsp/layoutdemo/sitemesh/products.jsp`
- Create: `src/main/webapp/WEB-INF/jsp/layoutdemo/common/header.jsp`
- Create: `src/main/webapp/WEB-INF/jsp/layoutdemo/common/menu.jsp`
- Create: `src/main/webapp/WEB-INF/jsp/layoutdemo/common/sidebar.jsp`
- Create: `src/main/webapp/WEB-INF/jsp/layoutdemo/common/footer.jsp`
- Create: `src/main/webapp/WEB-INF/jsp/layoutdemo/common/product-table.jsp`

- [ ] Add Tiles layout JSP with Tiles tags and comments explaining each Tiles feature.
- [ ] Add SiteMesh decorator JSP with matching visual structure.
- [ ] Add shared content fragments so the business page looks the same in both routes.

### Task 5: Learning Guide And Verification

**Files:**
- Create: `docs/tiles-to-sitemesh-demo-guide.md`
- Modify: `README.md`

- [ ] Add a Chinese guide explaining every important Tiles concept and its SiteMesh replacement.
- [ ] Add quick links to the two demo routes.
- [ ] Run Maven tests.
- [ ] Run Maven package.
- [ ] If dependency downloads are unavailable in the local environment, report that clearly with the command output summary.

