package com.example.strutsdemo.service4mvc;

import org.junit.Test;

import java.util.Map;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

public class LayoutDemoServiceTest {

    @Test
    public void buildsProductDashboardDataForBothLayoutDemos() {
        LayoutDemoService service = new LayoutDemoService();

        Map<String, Object> model = service.buildProductDashboardModel();

        assertEquals("商品看板", model.get("pageTitle"));
        assertEquals("tiles-vs-sitemesh", model.get("activeMenu"));
        assertTrue(model.containsKey("products"));
        assertTrue(model.containsKey("navItems"));
        assertTrue(model.containsKey("dashboardStats"));
        assertTrue(model.containsKey("pageTools"));
        assertFalse(((java.util.List<?>) model.get("products")).isEmpty());
    }
}
