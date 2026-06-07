package com.example.strutsdemo.service;

/**
 * 登录判断的“业务类”。
 *
 * <p>在真实项目中，Action 通常不直接写数据库查询或复杂业务逻辑，
 * 而是把这些事情交给 service 层。这里为了 Demo 简单起见，只判断固定账号。</p>
 */
public class LoginService {

    private static final String DEMO_USERNAME = "admin";
    private static final String DEMO_PASSWORD = "123456";

    /**
     * 判断用户名和密码是否正确。
     *
     * @param username JSP 表单提交过来的用户名
     * @param password JSP 表单提交过来的密码
     * @return true 表示登录成功，false 表示登录失败
     */
    public boolean isValidUser(String username, String password) {
        return DEMO_USERNAME.equals(username) && DEMO_PASSWORD.equals(password);
    }
}
