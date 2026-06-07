# JSP Struts1 Demo Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build a small Maven WAR project that demonstrates JSP + Struts1 login flow.

**Architecture:** JSP submits to `login.do`, Struts1 `ActionServlet` routes to `LoginAction`, `LoginForm` receives parameters, and `LoginService` checks credentials. The action forwards to success or error JSP.

**Tech Stack:** Java 8, JSP, Servlet API, Struts1 1.3.10, Maven WAR, JUnit 4.

---

### Task 1: Project Skeleton and Test

**Files:**
- Create: `pom.xml`
- Create: `src/test/java/com/example/strutsdemo/service/LoginServiceTest.java`

- [x] **Step 1: Create Maven WAR project descriptor**
- [x] **Step 2: Write failing tests for login behavior**
- [x] **Step 3: Run `mvn test` and expect failure before implementation**

### Task 2: Java Implementation

**Files:**
- Create: `src/main/java/com/example/strutsdemo/service/LoginService.java`
- Create: `src/main/java/com/example/strutsdemo/web/form/LoginForm.java`
- Create: `src/main/java/com/example/strutsdemo/web/action/LoginAction.java`

- [x] **Step 1: Implement login credential service**
- [x] **Step 2: Implement Struts1 form bean**
- [x] **Step 3: Implement Struts1 action**

### Task 3: Web Configuration and JSP Pages

**Files:**
- Create: `src/main/webapp/WEB-INF/web.xml`
- Create: `src/main/webapp/WEB-INF/struts-config.xml`
- Create: `src/main/webapp/index.jsp`
- Create: `src/main/webapp/success.jsp`
- Create: `src/main/webapp/error.jsp`

- [x] **Step 1: Configure Struts1 ActionServlet**
- [x] **Step 2: Configure form bean, action mapping, and forwards**
- [x] **Step 3: Create teaching-commented JSP pages**

### Task 4: Documentation and Verification

**Files:**
- Create: `README.md`

- [x] **Step 1: Document runtime, deployment, and request flow**
- [ ] **Step 2: Run `mvn test`**
- [ ] **Step 3: Run `mvn clean package`**
