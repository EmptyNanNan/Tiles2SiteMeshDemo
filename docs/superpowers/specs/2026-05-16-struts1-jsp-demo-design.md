# JSP + Struts1 Demo Design

## Goal

Create a small Maven WAR project that demonstrates the basic JSP + Struts1 request flow with a simple login page.

## Architecture

The demo uses a classic Struts1 structure:

- JSP pages render the UI and submit form data.
- `web.xml` routes `*.do` requests to Struts1 `ActionServlet`.
- `struts-config.xml` maps `/login` to `LoginAction` and `LoginForm`.
- `LoginAction` delegates credential checking to `LoginService`.

## Behavior

- The home page shows a login form.
- `admin / 123456` logs in successfully and forwards to `success.jsp`.
- Other inputs forward to `error.jsp`.

## Files

- `pom.xml`: Maven WAR configuration and dependencies.
- `src/main/webapp/index.jsp`: Login form.
- `src/main/webapp/success.jsp`: Success page.
- `src/main/webapp/error.jsp`: Failure page.
- `src/main/webapp/WEB-INF/web.xml`: Servlet mapping for Struts1.
- `src/main/webapp/WEB-INF/struts-config.xml`: Struts1 URL/Form/Action/forward mapping.
- `src/main/java/com/example/strutsdemo/service/LoginService.java`: Login rule.
- `src/main/java/com/example/strutsdemo/web/form/LoginForm.java`: Struts1 form bean.
- `src/main/java/com/example/strutsdemo/web/action/LoginAction.java`: Struts1 action.
- `src/test/java/com/example/strutsdemo/service/LoginServiceTest.java`: Login service tests.

## Notes

The source and configuration files include teaching comments because the intended reader is new to JSP and Struts1.
