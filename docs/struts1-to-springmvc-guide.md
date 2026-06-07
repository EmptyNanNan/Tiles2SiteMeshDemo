# Struts1 重构为 Spring MVC 指南

本文档以当前项目为例，详细说明如何将 Struts1 应用逐步重构为 Spring MVC。

---

## 目录

1. [架构对比](#1-架构对比)
2. [重构策略：并行运行，逐步迁移](#2-重构策略并行运行逐步迁移)
3. [Step 1：Maven 依赖调整](#step-1maven-依赖调整)
4. [Step 2：web.xml 添加 DispatcherServlet](#step-2webxml-添加-dispatcherservlet)
5. [Step 3：创建 Spring MVC 配置](#step-3创建-spring-mvc-配置)
6. [Step 4：ActionForm → DTO（POJO）](#step-4actionform--dtopojo)
7. [Step 5：Action → @Controller](#step-5action--controller)
8. [Step 6：Service 层加 @Service 注解](#step-6service-层加-service-注解)
9. [Step 7：JSP 页面调整](#step-7jsp-页面调整)
10. [Step 8：清理 Struts1 遗留物](#step-8清理-struts1-遗留物)
11. [三个功能的完整迁移示例](#三个功能的完整迁移示例)
12. [常见问题](#常见问题)

---

## 1. 架构对比

| 概念 | Struts1 | Spring MVC |
|---|---|---|
| 前端控制器 | `ActionServlet`（web.xml 配置） | `DispatcherServlet`（web.xml 配置） |
| 路由配置 | `struts-config.xml`（XML 文件） | `@RequestMapping` 注解（Java 代码） |
| 表单绑定 | `ActionForm`（需继承） | 普通 POJO（`@ModelAttribute`） |
| 控制器 | `Action`（需继承，重写 execute） | `@Controller`（普通类 + 注解） |
| 参数传递 | `HttpServletRequest` / `ActionForm` | 方法参数自动注入 |
| 视图跳转 | `ActionForward`（XML 配置 forward） | 返回视图名字符串 |
| 校验 | `ActionForm.validate()` + `ActionErrors` | `@Valid` + JSR-303 注解 |
| 依赖注入 | 手动 new（无内置 DI） | `@Autowired` / 构造器注入 |
| 消息资源 | `MessageResources.properties` + `<html:errors/>` | `MessageSource` + `BindingResult` |

**核心区别**：Struts1 依赖「继承 + XML 配置」，Spring MVC 依赖「注解 + 依赖注入」。

---

## 2. 重构策略：并行运行，逐步迁移

推荐做法是让 Struts1 和 Spring MVC **同时运行**，一个功能一个功能地迁移，而不是一次性替换。

```
阶段 1：两套框架并行   →  Struts1 (*.do) + Spring MVC (/mvc/*)
阶段 2：逐个迁移功能   →  登录 → 注册 → 用户列表
阶段 3：全部迁完后清理  →  删除 Struts1 依赖和配置
```

好处：每一步都可以独立验证，降低风险。

---

## Step 1：Maven 依赖调整

### 添加 Spring MVC 依赖

在 `pom.xml` 中添加：

```xml
<dependency>
    <groupId>org.springframework</groupId>
    <artifactId>spring-webmvc</artifactId>
    <version>5.3.39</version>
</dependency>
```

> 此阶段**不要删除** Struts1 依赖，保持两套并行。

### 最终清理时删除 Struts1 依赖

```xml
<!-- 迁移完成后删除 -->
<dependency>
    <groupId>org.apache.struts</groupId>
    <artifactId>struts-core</artifactId>
    <version>1.3.10</version>
</dependency>
```

---

## Step 2：web.xml 添加 DispatcherServlet

在 `web.xml` 中，保留原有的 `ActionServlet`，新增 `DispatcherServlet`：

```xml
<!-- 保留 Struts1 -->
<servlet>
    <servlet-name>action</servlet-name>
    <servlet-class>org.apache.struts.action.ActionServlet</servlet-class>
    <init-param>
        <param-name>config</param-name>
        <param-value>/WEB-INF/struts-config.xml</param-value>
    </init-param>
    <load-on-startup>2</load-on-startup>
</servlet>
<servlet-mapping>
    <servlet-name>action</servlet-name>
    <url-pattern>*.do</url-pattern>
</servlet-mapping>

<!-- 新增 Spring MVC -->
<servlet>
    <servlet-name>spring-mvc</servlet-name>
    <servlet-class>org.springframework.web.servlet.DispatcherServlet</servlet-class>
    <init-param>
        <param-name>contextConfigLocation</param-name>
        <param-value>/WEB-INF/spring-mvc.xml</param-value>
    </init-param>
    <load-on-startup>1</load-on-startup>
</servlet>
<servlet-mapping>
    <servlet-name>spring-mvc</servlet-name>
    <url-pattern>/mvc/*</url-pattern>
</servlet-mapping>
```

**关键点**：`*.do` 和 `/mvc/*` 互不冲突，两套框架各走各的路径。

> 全部迁移完成后，将 Spring MVC 的映射改为 `/`，并删除 Struts1 相关的 servlet 配置。

---

## Step 3：创建 Spring MVC 配置

创建 `WEB-INF/spring-mvc.xml`：

```xml
<?xml version="1.0" encoding="UTF-8"?>
<beans xmlns="http://www.springframework.org/schema/beans"
       xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
       xmlns:context="http://www.springframework.org/schema/context"
       xmlns:mvc="http://www.springframework.org/schema/mvc"
       xsi:schemaLocation="
           http://www.springframework.org/schema/beans
           http://www.springframework.org/schema/beans/spring-beans.xsd
           http://www.springframework.org/schema/context
           http://www.springframework.org/schema/context/spring-context.xsd
           http://www.springframework.org/schema/mvc
           http://www.springframework.org/schema/mvc/spring-mvc.xsd">

    <!-- 扫描 @Controller、@Service 注解 -->
    <context:component-scan base-package="com.example.strutsdemo"/>

    <!-- 启用 @RequestMapping 等注解 -->
    <mvc:annotation-driven/>

    <!-- JSP 视图解析器 -->
    <bean class="org.springframework.web.servlet.view.InternalResourceViewResolver">
        <property name="prefix" value="/"/>
        <property name="suffix" value=".jsp"/>
    </bean>
</beans>
```

---

## Step 4：ActionForm → DTO（POJO）

### Struts1（Before）

```java
// LoginForm.java — 必须继承 ActionForm
public class LoginForm extends ActionForm {
    private String username;
    private String password;
    // getter / setter
}

// RegisterForm.java — 继承 ActionForm + 重写 validate()
public class RegisterForm extends ActionForm {
    private String username;
    private String password;
    private String confirmPassword;

    @Override
    public ActionErrors validate(ActionMapping mapping, HttpServletRequest request) {
        ActionErrors errors = new ActionErrors();
        if (username == null || username.trim().isEmpty()) {
            errors.add("username", new ActionMessage("error.username.required"));
        }
        // ...更多校验
        return errors;
    }
}
```

### Spring MVC（After）

```java
// LoginDTO.java — 普通 POJO，无需继承任何类
@Data
public class LoginDTO {
    private String username;
    private String password;
}

// RegisterDTO.java — 用 JSR-303 注解替代 validate() 方法
@Data
public class RegisterDTO {

    @NotBlank(message = "用户名不能为空")
    private String username;

    @NotBlank(message = "密码不能为空")
    private String password;

    @NotBlank(message = "确认密码不能为空")
    private String confirmPassword;
}
```

### 迁移要点

| Struts1 | Spring MVC | 说明 |
|---|---|---|
| `extends ActionForm` | 去掉继承 | 普通 POJO 即可 |
| `validate()` 方法 | `@NotBlank` / `@Size` 等 JSR-303 注解 | 需添加 `hibernate-validator` 依赖 |
| `ActionErrors` / `ActionMessage` | `BindingResult` | 在 Controller 方法参数中接收 |
| `MessageResources.properties` | `message` 属性直接写在注解上 | 也可用 `MessageSource` |
| `struts-config.xml` 中声明 `<form-bean>` | 不需要 | Spring 自动绑定 |

---

## Step 5：Action → @Controller

### Struts1（Before）— LoginAction

```java
public class LoginAction extends Action {
    private final LoginService loginService = new LoginService();

    @Override
    public ActionForward execute(
            ActionMapping mapping, ActionForm form,
            HttpServletRequest request, HttpServletResponse response) {

        LoginForm loginForm = (LoginForm) form;
        boolean valid = loginService.isValidUser(
                loginForm.getUsername(), loginForm.getPassword());

        if (valid) {
            request.setAttribute("username", loginForm.getUsername());
            return mapping.findForward("success");
        }
        request.setAttribute("message", "用户名或密码错误");
        return mapping.findForward("error");
    }
}
```

### Spring MVC（After）— LoginController

```java
@Controller
@RequiredArgsConstructor
public class LoginController {

    private final LoginService loginService;  // Spring 自动注入

    @GetMapping("/login")
    public String showLoginForm() {
        return "index";
    }

    @PostMapping("/login")
    public String login(@ModelAttribute LoginDTO loginDTO, Model model) {
        boolean valid = loginService.isValidUser(
                loginDTO.getUsername(), loginDTO.getPassword());

        if (valid) {
            model.addAttribute("username", loginDTO.getUsername());
            return "success";
        }
        model.addAttribute("message", "用户名或密码错误");
        return "error";
    }
}
```

### 迁移要点

| Struts1 | Spring MVC | 说明 |
|---|---|---|
| `extends Action` | `@Controller` | 不用继承，加注解即可 |
| `execute()` 方法 | 多个 `@GetMapping` / `@PostMapping` 方法 | 一个 Action 只有一个 execute；一个 Controller 可以有多个处理方法 |
| `ActionForm form` 参数 | `@ModelAttribute DTO` | 自动绑定，无需类型转换 |
| `request.setAttribute()` | `Model model` | 用 `model.addAttribute()` |
| `mapping.findForward("success")` | `return "success"` | 直接返回视图名 |
| `struts-config.xml` 配置路径 | `@RequestMapping("/path")` | 路由写在代码上 |
| `new LoginService()` | 构造器注入 | Spring 管理生命周期 |

---

## Step 6：Service 层加 @Service 注解

### Struts1（Before）

```java
// 普通 Java 类，Action 里直接 new
public class UserService {
    private static final ConcurrentHashMap<String, User> USERS = new ConcurrentHashMap<>();

    public boolean register(String username, String password) { ... }
    public List<User> getAllUsers() { ... }
}

// Action 中使用
public class RegisterAction extends Action {
    private final UserService userService = new UserService();  // 手动创建
    // ...
}
```

### Spring MVC（After）

```java
// 添加 @Service 注解，交给 Spring 管理
@Service
public class UserService {
    private final ConcurrentHashMap<String, User> users = new ConcurrentHashMap<>();

    public boolean register(String username, String password) { ... }
    public List<User> getAllUsers() { ... }
}

// Controller 中使用 —— 构造器注入
@Controller
@RequiredArgsConstructor
public class RegisterController {
    private final UserService userService;  // Spring 自动注入
    // ...
}
```

### 迁移要点

- 给 Service 类加 `@Service` 注解
- 去掉 Action/Controller 中的 `new Service()` 
- 改为通过构造器或 `@Autowired` 注入
- `static` 数据存储可以保留（因为 Spring Bean 默认单例）
- 如果 Struts1 的 Service 中有 `static` 共享状态，转成实例字段即可

---

## Step 7：JSP 页面调整

### 表单 action 路径

```jsp
<%-- Struts1: 提交到 *.do --%>
<form action="login.do" method="post">

<%-- Spring MVC: 提交到 Controller 映射的路径 --%>
<form action="${pageContext.request.contextPath}/mvc/login" method="post">
```

> 并行阶段 Spring MVC 路径带 `/mvc` 前缀；全部迁完后改为 `/login`。

### 页面链接

```jsp
<%-- Struts1 --%>
<a href="userList.do">用户列表</a>

<%-- Spring MVC --%>
<a href="${pageContext.request.contextPath}/mvc/userList">用户列表</a>
```

### Struts1 标签库

如果 JSP 中用了 Struts1 标签库（如 `<html:errors/>`），需要替换：

```jsp
<%-- Struts1: 显示校验错误 --%>
<%@ taglib uri="http://struts.apache.org/tags-html" prefix="html" %>
<html:errors/>

<%-- Spring MVC: 用 Spring form 标签或手动显示 --%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<form:errors path="*" cssClass="error"/>
```

### 不需要改的部分

- EL 表达式（`${username}`、`${message}`）→ 两套框架都支持
- JSTL 标签（`<c:forEach>`）→ 和框架无关
- 纯 HTML/CSS → 和框架无关

---

## Step 8：清理 Struts1 遗留物

全部功能迁移完成并验证后，执行以下清理：

### 删除文件

```
src/main/java/.../web/action/LoginAction.java       ← Struts1 Action
src/main/java/.../web/action/RegisterAction.java     ← Struts1 Action
src/main/java/.../web/action/UserListAction.java     ← Struts1 Action
src/main/java/.../web/form/LoginForm.java            ← Struts1 ActionForm
src/main/java/.../web/form/RegisterForm.java         ← Struts1 ActionForm
src/main/webapp/WEB-INF/struts-config.xml            ← Struts1 路由配置
src/main/resources/MessageResources.properties       ← Struts1 消息资源
```

### 修改 web.xml

删除 ActionServlet 配置，将 DispatcherServlet 映射改为 `/`：

```xml
<!-- 删除 Struts1 servlet 和 mapping -->

<!-- Spring MVC 映射改为 / -->
<servlet-mapping>
    <servlet-name>spring-mvc</servlet-name>
    <url-pattern>/</url-pattern>
</servlet-mapping>
```

### 修改 pom.xml

```xml
<!-- 删除 Struts1 依赖 -->
<dependency>
    <groupId>org.apache.struts</groupId>
    <artifactId>struts-core</artifactId>
    <version>1.3.10</version>
</dependency>
```

### 修改 JSP

- 删除所有 Struts1 taglib 引用（`<%@ taglib uri="http://struts.apache.org/tags-html" ...`）
- 将 `*.do` 链接改为 Spring MVC 路径

---

## 三个功能的完整迁移示例

### 示例 1：登录功能

本项目中，登录功能已完成迁移：

| 层 | Struts1 文件 | Spring MVC 文件 |
|---|---|---|
| Form/DTO | `LoginForm.java`（extends ActionForm） | `LoginDTO.java`（@Data POJO） |
| Action/Controller | `LoginAction.java`（extends Action） | `LoginController.java`（@Controller） |
| Service | `LoginService.java`（手动 new） | `LoginService.java`（加 @Service，注入） |
| Config | `struts-config.xml` 中的 /login mapping | `@PostMapping("/login")` 注解 |
| JSP | `action="login.do"` | `action="${ctx}/mvc/login"` |

### 示例 2：注册功能（待迁移）

**迁移步骤：**

1. 创建 `RegisterDTO.java`：
   ```java
   @Data
   public class RegisterDTO {
       @NotBlank(message = "用户名不能为空")
       private String username;
       @NotBlank(message = "密码不能为空")
       private String password;
       @NotBlank(message = "确认密码不能为空")
       private String confirmPassword;
   }
   ```

2. 创建 `RegisterController.java`：
   ```java
   @Controller
   @RequiredArgsConstructor
   public class RegisterController {
       private final UserService userService;

       @GetMapping("/register")
       public String showRegisterForm() {
           return "register";
       }

       @PostMapping("/register")
       public String register(@Valid @ModelAttribute RegisterDTO dto,
                              BindingResult result, Model model) {
           // JSR-303 校验失败
           if (result.hasErrors()) {
               return "register";
           }
           // 两次密码不一致
           if (!dto.getPassword().equals(dto.getConfirmPassword())) {
               model.addAttribute("errorMessage", "两次密码输入不一致");
               return "register";
           }
           // 用户名已存在
           if (userService.isUsernameTaken(dto.getUsername())) {
               model.addAttribute("errorMessage", "用户名已被注册");
               return "register";
           }
           userService.register(dto.getUsername(), dto.getPassword());
           model.addAttribute("username", dto.getUsername());
           return "success";
       }
   }
   ```

3. 给 `UserService` 加 `@Service` 注解

4. JSP 中：
   - 删除 `<%@ taglib uri="http://struts.apache.org/tags-html" ...%>`
   - 表单 action 改为 `${pageContext.request.contextPath}/mvc/register`

5. 删除 `RegisterForm.java`、`RegisterAction.java`
6. 从 `struts-config.xml` 中移除 register 相关配置

### 示例 3：用户列表（待迁移）

**迁移步骤：**

1. 创建 `UserListController.java`：
   ```java
   @Controller
   @RequiredArgsConstructor
   public class UserListController {
       private final UserService userService;

       @GetMapping("/userList")
       public String listUsers(Model model) {
           model.addAttribute("userList", userService.getAllUsers());
           return "userList";
       }
   }
   ```

2. JSP 中：链接从 `userList.do` 改为 `${pageContext.request.contextPath}/mvc/userList`

3. 删除 `UserListAction.java`
4. 从 `struts-config.xml` 中移除 userList 相关配置

---

## 常见问题

### Q: 两套框架会冲突吗？

不会。Struts1 监听 `*.do`，Spring MVC 监听 `/mvc/*`（或其他自定义前缀），URL 不重叠。

### Q: 迁移一半能正常运行吗？

可以。已迁移的功能走 Spring MVC 路径，未迁移的继续走 `*.do`。

### Q: Service 层在两套框架之间能共享吗？

在并行阶段，Struts1 的 Action 会 `new Service()`，Spring MVC 用 `@Autowired` 注入。
如果 Service 中有 `static` 共享状态（如本项目的 `ConcurrentHashMap`），两边看到的是同一份数据。
迁移完成后统一用 Spring 注入即可。

### Q: JSR-303 校验需要额外依赖吗？

需要添加 `hibernate-validator`：

```xml
<dependency>
    <groupId>org.hibernate.validator</groupId>
    <artifactId>hibernate-validator</artifactId>
    <version>6.2.5.Final</version>
</dependency>
```

### Q: 迁移顺序有讲究吗？

建议先迁移独立功能（如用户列表），再迁移有表单校验的功能（如注册），最后迁移核心功能（如登录）。从简单到复杂，降低出错风险。
