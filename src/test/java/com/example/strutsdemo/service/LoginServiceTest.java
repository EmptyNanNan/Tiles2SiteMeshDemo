package com.example.strutsdemo.service;

import org.junit.Test;

import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

/**
 * 这个测试只验证“登录规则”，不依赖 JSP 或 Struts 容器。
 * 这样以后即使页面或配置改动，也能快速确认核心判断没有被改坏。
 */
public class LoginServiceTest {

    @Test
    public void acceptsAdminWithExpectedPassword() {
        LoginService service = new LoginService();

        assertTrue(service.isValidUser("admin", "123456"));
    }

    @Test
    public void rejectsWrongPassword() {
        LoginService service = new LoginService();

        assertFalse(service.isValidUser("admin", "wrong"));
    }

    @Test
    public void rejectsBlankInput() {
        LoginService service = new LoginService();

        assertFalse(service.isValidUser("", "123456"));
        assertFalse(service.isValidUser("admin", ""));
    }
}
