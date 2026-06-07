# Struts1 到 SpringMVC 重构计划

> **给自动化执行者的说明：** 必须使用子技能：优先使用 `superpowers:subagent-driven-development`，也可以使用 `superpowers:executing-plans`，并按任务逐项执行。步骤使用复选框（`- [ ]`）语法进行跟踪。

**目标：** 将当前的 JSP + Struts1 登录 Demo 重构为 JSP + SpringMVC 登录 Demo，同时保持用户可见行为不变。

**架构：** 用 SpringMVC 的 `DispatcherServlet`、注解式控制器映射和普通表单对象，替换 Struts1 的 `ActionServlet`、`struts-config.xml`、`Action` 和 `ActionForm`。继续使用 JSP 作为视图技术，并保留 `LoginService` 作为业务规则边界。

**技术栈：** Java 8、Maven WAR、Servlet API 3.1、JSP 2.3、Spring Web MVC 5.3.x、JUnit 4。

---

## 当前 Struts1 流程

当前项目使用的请求链路如下：

```text
浏览器提交 index.jsp 表单
        |
        v
login.do
        |
        v
web.xml 将 *.do 映射到 org.apache.struts.action.ActionServlet
        |
        v
WEB-INF/struts-config.xml 将 /login 映射到 LoginAction 和 LoginForm
        |
        v
LoginForm 接收 username/password
        |
        v
LoginAction 调用 LoginService
        |
        v
success.jsp 或 error.jsp
```

重要的现有文件：

- `pom.xml`：声明 Struts1、Servlet/JSP API、JUnit、Lombok。
- `src/main/webapp/WEB-INF/web.xml`：配置 Struts1 的 `ActionServlet`。
- `src/main/webapp/WEB-INF/struts-config.xml`：声明 `loginForm`、`/login` 和页面跳转。
- `src/main/java/com/example/strutsdemo/web/action/LoginAction.java`：Struts1 控制器。
- `src/main/java/com/example/strutsdemo/web/form/LoginForm.java`：继承 `ActionForm` 的 Struts1 表单 Bean。
- `src/main/java/com/example/strutsdemo/service/LoginService.java`：登录规则。
- `src/main/webapp/index.jsp`：登录表单，提交到 `login.do`。
- `src/main/webapp/success.jsp`：成功页面，读取 `${username}`。
- `src/main/webapp/error.jsp`：错误页面，读取 `${message}`。
- `src/test/java/com/example/strutsdemo/service/LoginServiceTest.java`：service 单元测试。

## 推荐迁移策略

采用直接替换为 SpringMVC 的方式，不使用 Spring Boot。

这样可以让项目结构尽量贴近当前教学 Demo：Maven 仍然构建 WAR，Tomcat 仍然负责部署，JSP 文件仍然放在 `src/main/webapp` 下，迁移重点集中在 MVC 框架差异上，而不是引入 Boot 打包方式、内嵌服务器行为或新的应用目录结构。

其它可选策略：

- **重写为 Spring Boot MVC：** 启动方式更现代、更简单，但会比本 Demo 所需更大幅度改变打包和运行模型。
- **迁移期间 Struts1 + SpringMVC 混合共存：** 对大型系统有价值，但当前项目只有一个 Action 和一个 Form，没有必要引入这种复杂度。

## 目标 SpringMVC 流程

重构后，请求链路应变为：

```text
浏览器打开 /
        |
        v
SpringMVC DispatcherServlet
        |
        v
LoginController.showLoginForm()
        |
        v
index.jsp

浏览器提交 index.jsp 表单
        |
        v
/login
        |
        v
LoginController.login(LoginForm form, Model model)
        |
        v
LoginService.isValidUser(username, password)
        |
        v
success.jsp 或 error.jsp
```

用户可见行为保持不变：

- 登录页面接收 `username` 和 `password`。
- `admin / 123456` 显示成功页面。
- 其它输入显示错误页面。
- 成功页面仍然可以显示提交的用户名。
- 错误页面仍然可以显示错误消息。

---

### 任务 1：更新 Maven 依赖

**文件：**
- 修改：`pom.xml`

- [ ] **步骤 1：移除 Struts1 依赖**

移除这个依赖：

```xml
<dependency>
    <groupId>org.apache.struts</groupId>
    <artifactId>struts-core</artifactId>
    <version>1.3.10</version>
</dependency>
```

- [ ] **步骤 2：添加 SpringMVC 依赖**

添加这个依赖：

```xml
<dependency>
    <groupId>org.springframework</groupId>
    <artifactId>spring-webmvc</artifactId>
    <version>5.3.39</version>
</dependency>
```

- [ ] **步骤 3：判断是否仍然需要 Lombok**

如果 `LoginForm` 继续使用 Lombok 注解，则保留这个依赖：

```xml
<dependency>
    <groupId>org.projectlombok</groupId>
    <artifactId>lombok</artifactId>
    <version>1.18.34</version>
    <scope>provided</scope>
</dependency>
```

如果 `LoginForm` 改为显式编写 getter 和 setter，则从 `pom.xml` 中移除 Lombok。

- [ ] **步骤 4：验证依赖解析**

运行：

```text
D:\Develop\Maven\apache-maven-3.6.3\bin\mvn.cmd test
```

此时预期结果：编译可能会失败，因为源码中仍然存在 Struts 类。依赖下载本身应该成功。

---

### 任务 2：替换 Struts1 Servlet 配置

**文件：**
- 修改：`src/main/webapp/WEB-INF/web.xml`
- 新建：`src/main/webapp/WEB-INF/spring-mvc.xml`
- 稍后删除：`src/main/webapp/WEB-INF/struts-config.xml`

- [ ] **步骤 1：用 SpringMVC 的 `DispatcherServlet` 替换 `ActionServlet`**

将 `web.xml` 改为配置 SpringMVC：

```xml
<?xml version="1.0" encoding="UTF-8"?>
<web-app xmlns="http://xmlns.jcp.org/xml/ns/javaee"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://xmlns.jcp.org/xml/ns/javaee http://xmlns.jcp.org/xml/ns/javaee/web-app_3_1.xsd"
         version="3.1">

    <display-name>JSP SpringMVC Demo</display-name>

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
        <url-pattern>/</url-pattern>
    </servlet-mapping>

    <welcome-file-list>
        <welcome-file>index.jsp</welcome-file>
    </welcome-file-list>
</web-app>
```

- [ ] **步骤 2：添加 SpringMVC XML 配置**

新建 `src/main/webapp/WEB-INF/spring-mvc.xml`：

```xml
<?xml version="1.0" encoding="UTF-8"?>
<beans xmlns="http://www.springframework.org/schema/beans"
       xmlns:context="http://www.springframework.org/schema/context"
       xmlns:mvc="http://www.springframework.org/schema/mvc"
       xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
       xsi:schemaLocation="
           http://www.springframework.org/schema/beans https://www.springframework.org/schema/beans/spring-beans.xsd
           http://www.springframework.org/schema/context https://www.springframework.org/schema/context/spring-context.xsd
           http://www.springframework.org/schema/mvc https://www.springframework.org/schema/mvc/spring-mvc.xsd">

    <context:component-scan base-package="com.example.strutsdemo"/>
    <mvc:annotation-driven/>

    <bean class="org.springframework.web.servlet.view.InternalResourceViewResolver">
        <property name="prefix" value="/"/>
        <property name="suffix" value=".jsp"/>
    </bean>
</beans>
```

- [ ] **步骤 3：控制器迁移完成后移除 Struts 配置**

在任务 4 完成前，不要删除 `struts-config.xml`。当源码和配置文件中不再引用 Struts1 后，再删除：

```text
src/main/webapp/WEB-INF/struts-config.xml
```

---

### 任务 3：转换表单对象

**文件：**
- 修改：`src/main/java/com/example/strutsdemo/web/form/LoginForm.java`

- [ ] **步骤 1：移除 Struts 继承关系**

将 `LoginForm` 从 Struts 的 `ActionForm` 改为普通 Java 对象：

```java
package com.example.strutsdemo.web.form;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class LoginForm {

    private String username;
    private String password;
}
```

只要表单字段名仍然是 `username` 和 `password`，SpringMVC 就能把请求参数绑定到这个对象上。

- [ ] **步骤 2：不使用 Lombok 的替代方案**

如果任务 1 中移除了 Lombok，则使用显式方法：

```java
package com.example.strutsdemo.web.form;

public class LoginForm {

    private String username;
    private String password;

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }
}
```

---

### 任务 4：用 `LoginController` 替换 `LoginAction`

**文件：**
- 删除：`src/main/java/com/example/strutsdemo/web/action/LoginAction.java`
- 新建：`src/main/java/com/example/strutsdemo/web/controller/LoginController.java`
- 修改：`src/main/java/com/example/strutsdemo/service/LoginService.java`

- [ ] **步骤 1：让 `LoginService` 成为 Spring Bean**

更新 `LoginService`：

```java
package com.example.strutsdemo.service;

import org.springframework.stereotype.Service;

@Service
public class LoginService {

    private static final String DEMO_USERNAME = "admin";
    private static final String DEMO_PASSWORD = "123456";

    public boolean isValidUser(String username, String password) {
        return DEMO_USERNAME.equals(username) && DEMO_PASSWORD.equals(password);
    }
}
```

- [ ] **步骤 2：创建 SpringMVC 控制器**

创建 `LoginController`：

```java
package com.example.strutsdemo.web.controller;

import com.example.strutsdemo.service.LoginService;
import com.example.strutsdemo.web.form.LoginForm;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

@Controller
public class LoginController {

    private final LoginService loginService;

    public LoginController(LoginService loginService) {
        this.loginService = loginService;
    }

    @GetMapping("/")
    public String showLoginForm() {
        return "index";
    }

    @PostMapping("/login")
    public String login(@ModelAttribute LoginForm loginForm, Model model) {
        boolean validUser = loginService.isValidUser(
                loginForm.getUsername(),
                loginForm.getPassword());

        if (validUser) {
            model.addAttribute("username", loginForm.getUsername());
            return "success";
        }

        model.addAttribute("message", "用户名或密码错误，请使用 admin / 123456 试试。");
        return "error";
    }
}
```

- [ ] **步骤 3：删除旧的 Struts Action**

删除：

```text
src/main/java/com/example/strutsdemo/web/action/LoginAction.java
```

---

### 任务 5：更新 JSP 表单 URL 和链接

**文件：**
- 修改：`src/main/webapp/index.jsp`
- 修改：`src/main/webapp/success.jsp`
- 修改：`src/main/webapp/error.jsp`

- [ ] **步骤 1：修改登录表单提交地址**

在 `index.jsp` 中，将：

```html
<form action="login.do" method="post">
```

改为：

```html
<form action="${pageContext.request.contextPath}/login" method="post">
```

- [ ] **步骤 2：修改返回链接**

在 `success.jsp` 和 `error.jsp` 中，将指向 `index.jsp` 的链接：

```html
<a href="index.jsp">返回首页</a>
```

或者：

```html
<a href="index.jsp">返回重新登录</a>
```

改为：

```html
<a href="${pageContext.request.contextPath}/">返回首页</a>
```

- [ ] **步骤 3：保留 JSP EL 属性**

下面这些内容不需要修改：

```jsp
${username}
${message}
```

SpringMVC 的 `Model` 属性会以同样的方式暴露到 JSP 的 request 作用域中，现有页面可以继续读取。

---

### 任务 6：移除 Struts 相关产物

**文件：**
- 删除：`src/main/webapp/WEB-INF/struts-config.xml`
- 检查：`pom.xml`
- 检查：`src/main/java`
- 检查：`src/main/webapp`

- [ ] **步骤 1：删除 Struts 配置**

删除：

```text
src/main/webapp/WEB-INF/struts-config.xml
```

- [ ] **步骤 2：搜索 Struts 引用**

在项目根目录运行：

```text
Get-ChildItem -Recurse -File src,pom.xml | Select-String -Pattern "struts|ActionServlet|ActionForm|ActionForward|ActionMapping|\\.do"
```

预期结果：不再存在有效的 Struts 依赖、导入、类或 `.do` 表单提交地址。迁移文档中的教学文字可以保留。

---

### 任务 7：更新测试

**文件：**
- 保留：`src/test/java/com/example/strutsdemo/service/LoginServiceTest.java`
- 可选新建：`src/test/java/com/example/strutsdemo/web/controller/LoginControllerTest.java`
- 可选修改：`pom.xml`

- [ ] **步骤 1：保留 service 单元测试**

现有的 `LoginServiceTest` 应继续通过，因为业务规则没有变化。

- [ ] **步骤 2：可选添加控制器测试**

对于学习 Demo 来说，在 Tomcat 中手动验证已经足够。如果需要自动化控制器测试，可以添加 `spring-test`：

```xml
<dependency>
    <groupId>org.springframework</groupId>
    <artifactId>spring-test</artifactId>
    <version>5.3.39</version>
    <scope>test</scope>
</dependency>
```

之后可以在后续任务中用 Spring MockMvc 测试 `LoginController`。除非项目需要 CI 级别的控制器覆盖，否则保持这一项为可选。

---

### 任务 8：验证构建和运行行为

**文件：**
- 检查 `target/` 下生成的 WAR

- [ ] **步骤 1：运行单元测试**

运行：

```text
D:\Develop\Maven\apache-maven-3.6.3\bin\mvn.cmd test
```

预期结果：

```text
BUILD SUCCESS
```

- [ ] **步骤 2：打包 WAR**

运行：

```text
D:\Develop\Maven\apache-maven-3.6.3\bin\mvn.cmd clean package
```

预期结果：

```text
BUILD SUCCESS
```

WAR 应生成在：

```text
target/struts1-jsp-demo.war
```

迁移期间可以保留这个产物名称，也可以后续在 `pom.xml` 中改名为 `springmvc-jsp-demo`。

- [ ] **步骤 3：部署到 Tomcat**

将 WAR 复制到 Tomcat 的 `webapps` 目录，启动 Tomcat，然后打开：

```text
http://localhost:8080/struts1-jsp-demo/
```

- [ ] **步骤 4：验证登录成功**

提交：

```text
username: admin
password: 123456
```

预期页面：成功视图，显示用户名。

- [ ] **步骤 5：验证登录失败**

提交：

```text
username: admin
password: wrong
```

预期页面：错误视图，显示配置好的错误消息。

---

## 重构后的最终文件布局

预期源码布局：

```text
pom.xml
src/main/java/com/example/strutsdemo/service/LoginService.java
src/main/java/com/example/strutsdemo/web/controller/LoginController.java
src/main/java/com/example/strutsdemo/web/form/LoginForm.java
src/main/webapp/index.jsp
src/main/webapp/success.jsp
src/main/webapp/error.jsp
src/main/webapp/WEB-INF/web.xml
src/main/webapp/WEB-INF/spring-mvc.xml
src/test/java/com/example/strutsdemo/service/LoginServiceTest.java
```

删除的文件：

```text
src/main/java/com/example/strutsdemo/web/action/LoginAction.java
src/main/webapp/WEB-INF/struts-config.xml
```

## 注意事项和风险

- SpringMVC 5.3.x 仍然使用 `javax.servlet`，这与当前 Servlet 3.1 和 Tomcat 8/9 的风格匹配。除非项目也迁移到 Jakarta EE 包名和 Tomcat 10+，否则不要使用 Spring Framework 6。
- 对这个 Demo 来说，把 JSP 放在 webapp 根目录是可以工作的，但真实项目通常会把 JSP 放在 `WEB-INF/views` 下，防止浏览器直接访问 JSP。这个可以作为基础迁移完成后的第二阶段重构。
- 当前源码注释和 README 在某些终端环境中可能显示为乱码。编辑文件时请保持 UTF-8 编码，并在 IDE 中确认中文显示正常。
