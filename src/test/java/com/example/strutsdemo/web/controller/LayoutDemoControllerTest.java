package com.example.strutsdemo.web.controller;

import com.example.strutsdemo.service4mvc.LayoutDemoService;
import org.junit.Test;
import org.springframework.ui.ConcurrentModel;

import java.util.Map;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;

public class LayoutDemoControllerTest {

    @Test
    public void tilesRouteReturnsTilesDefinitionNameAndSharedModel() {
        LayoutDemoController controller = new LayoutDemoController(new LayoutDemoService());
        ConcurrentModel model = new ConcurrentModel();

        String viewName = controller.showTilesProducts(model);

        assertEquals("tiles.products.dashboard", viewName);
        assertDashboardModel(model.asMap());
    }

    @Test
    public void sitemeshRouteReturnsNormalJspViewNameAndSharedModel() {
        LayoutDemoController controller = new LayoutDemoController(new LayoutDemoService());
        ConcurrentModel model = new ConcurrentModel();

        String viewName = controller.showSiteMeshProducts(model);

        assertEquals("WEB-INF/jsp/layoutdemo/sitemesh/products", viewName);
        assertDashboardModel(model.asMap());
    }

    private void assertDashboardModel(Map<String, Object> model) {
        assertEquals("商品看板", model.get("pageTitle"));
        assertEquals("tiles-vs-sitemesh", model.get("activeMenu"));
        assertTrue(model.containsKey("products"));
        assertTrue(model.containsKey("navItems"));
        assertTrue(model.containsKey("dashboardStats"));
        assertTrue(model.containsKey("pageTools"));
    }
}
