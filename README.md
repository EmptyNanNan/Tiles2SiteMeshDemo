# JSP + Struts1 Demo

这是一个最小可运行的 `JSP + Struts1` 学习 Demo，使用 Maven 构建，最终打包成 `war` 文件部署到 Tomcat。

## 运行环境

- JDK 8
- Maven 3.x
- Tomcat 8 或 Tomcat 9

> Struts1 是比较老的 Java Web 框架，建议用 JDK 8 学习和运行。

## 如何运行

### 方式一：在 IDEA 中运行 Maven

如果你没有配置 Maven 环境变量，也可以直接在 IDEA 中指定 Maven 目录：

```text
D:\Develop\Maven\apache-maven-3.6.3
```

然后在 IDEA 的 Maven 面板中执行：

```text
clean package
```

### 方式二：在命令行中使用 Maven 完整路径

如果不想配置全局环境变量，可以在当前目录执行：

```bash
D:\Develop\Maven\apache-maven-3.6.3\bin\mvn.cmd clean package
```

如果你的执行环境不能写入 Maven 默认本地仓库，可以临时把依赖下载到当前项目目录：

```bash
D:\Develop\Maven\apache-maven-3.6.3\bin\mvn.cmd "-Dmaven.repo.local=./.m2/repository" clean package
```

这个参数只影响本次命令，不会修改全局环境变量，也不会修改 Maven 的 `settings.xml`。在 PowerShell 中建议像上面这样给 `-Dmaven.repo.local=...` 加引号，避免参数被拆开。

如果你已经有完整的本地 Maven 缓存，但当前环境不能联网，可以使用离线模式：

```bash
D:\Develop\Maven\apache-maven-3.6.3\bin\mvn.cmd -o -llr clean package
```

这里的 `-o` 表示离线构建，`-llr` 表示使用旧版本地仓库读取方式；当本地缓存来自不同镜像 ID 时，它能减少 Maven 对远程来源标记的检查。

打包成功后，会生成：

```text
target/struts1-jsp-demo.war
```

把这个 war 文件复制到 Tomcat 的 `webapps` 目录，然后启动 Tomcat。

访问地址通常是：

```text
http://localhost:8080/struts1-jsp-demo/
```

测试账号：

```text
用户名：admin
密码：123456
```

## 目录说明

```text
pom.xml
src/main/java/com/example/strutsdemo/service/LoginService.java
src/main/java/com/example/strutsdemo/web/form/LoginForm.java
src/main/java/com/example/strutsdemo/web/action/LoginAction.java
src/main/webapp/index.jsp
src/main/webapp/success.jsp
src/main/webapp/error.jsp
src/main/webapp/WEB-INF/web.xml
src/main/webapp/WEB-INF/struts-config.xml
src/test/java/com/example/strutsdemo/service/LoginServiceTest.java
```

核心文件说明：

- `index.jsp`：登录页面，提交表单到 `login.do`
- `web.xml`：把所有 `*.do` 请求交给 Struts1 的 `ActionServlet`
- `struts-config.xml`：告诉 Struts1 `/login` 应该交给哪个 `Action`
- `LoginForm`：接收 JSP 表单提交的 `username` 和 `password`
- `LoginAction`：处理登录请求，并决定跳转成功页还是失败页
- `LoginService`：保存登录判断逻辑

## 请求流程

一次登录请求大概是这样流转的：

```text
浏览器提交 index.jsp 表单
        |
        v
login.do
        |
        v
web.xml 中的 ActionServlet
        |
        v
struts-config.xml 找到 /login 配置
        |
        v
LoginForm 接收 username/password
        |
        v
LoginAction 执行登录判断
        |
        v
success.jsp 或 error.jsp
```

## 学习重点

1. JSP 中表单字段的 `name` 要和 `ActionForm` 的属性名一致。
2. `web.xml` 负责把请求交给 Struts1。
3. `struts-config.xml` 负责把 URL、Form、Action 和 JSP 页面串起来。
4. `Action` 不建议写太多业务逻辑，复杂逻辑可以放到 `Service` 类里。

## 常用命令

运行测试：

```bash
D:\Develop\Maven\apache-maven-3.6.3\bin\mvn.cmd test
```

打包：

```bash
D:\Develop\Maven\apache-maven-3.6.3\bin\mvn.cmd clean package
```

清理构建结果：

```bash
D:\Develop\Maven\apache-maven-3.6.3\bin\mvn.cmd clean
```

## Tiles 与 SiteMesh 对照 Demo

项目中新增了一组 SpringMVC + JSP 布局迁移对照页面：

```text
http://localhost:8080/struts1-jsp-demo/mvc/tiles/products
http://localhost:8080/struts1-jsp-demo/mvc/sitemesh/products
```

两条路由展示同一个商品看板。Tiles 版通过 `tiles-defs.xml` 组合布局；SiteMesh 版通过 `sitemesh3.xml` 和 decorator 装饰普通 JSP。

详细说明见：

```text
docs/tiles-to-sitemesh-demo-guide.md
```
