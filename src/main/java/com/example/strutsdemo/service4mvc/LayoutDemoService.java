package com.example.strutsdemo.service4mvc;

import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Service
public class LayoutDemoService {

    public Map<String, Object> buildProductDashboardModel() {
        Map<String, Object> model = new LinkedHashMap<>();
        model.put("pageTitle", "商品看板");
        model.put("activeMenu", "tiles-vs-sitemesh");
        model.put("breadcrumb", "首页 / 布局迁移 / 商品看板");
        model.put("products", buildProducts());
        model.put("navItems", buildNavItems());
        model.put("dashboardStats", buildDashboardStats());
        model.put("pageTools", buildPageTools());
        return model;
    }

    private List<Map<String, Object>> buildProducts() {
        List<Map<String, Object>> products = new ArrayList<>();
        products.add(product("P-1001", "机械键盘", "外设", 399, "上架"));
        products.add(product("P-1002", "人体工学椅", "办公", 1299, "补货中"));
        products.add(product("P-1003", "27 寸显示器", "数码", 1699, "上架"));
        return products;
    }

    private Map<String, Object> product(String code, String name, String category, int price, String status) {
        Map<String, Object> product = new LinkedHashMap<>();
        product.put("code", code);
        product.put("name", name);
        product.put("category", category);
        product.put("price", price);
        product.put("status", status);
        return product;
    }

    private List<Map<String, String>> buildNavItems() {
        List<Map<String, String>> navItems = new ArrayList<>();
        navItems.add(navItem("dashboard", "概览", "../tiles/products"));
        navItems.add(navItem("tiles-vs-sitemesh", "布局迁移", "../tiles/products"));
        navItems.add(navItem("settings", "系统设置", "#"));
        return navItems;
    }

    private Map<String, String> navItem(String key, String label, String url) {
        Map<String, String> item = new LinkedHashMap<>();
        item.put("key", key);
        item.put("label", label);
        item.put("url", url);
        return item;
    }

    private List<Map<String, String>> buildDashboardStats() {
        List<Map<String, String>> stats = new ArrayList<>();
        stats.add(stat("SKU 数", "3"));
        stats.add(stat("平均价格", "966"));
        stats.add(stat("待补货", "1"));
        return stats;
    }

    private Map<String, String> stat(String label, String value) {
        Map<String, String> stat = new LinkedHashMap<>();
        stat.put("label", label);
        stat.put("value", value);
        return stat;
    }

    private List<Map<String, String>> buildPageTools() {
        List<Map<String, String>> tools = new ArrayList<>();
        tools.add(pageTool("导出", "#"));
        tools.add(pageTool("新建商品", "#"));
        return tools;
    }

    private Map<String, String> pageTool(String label, String url) {
        Map<String, String> tool = new LinkedHashMap<>();
        tool.put("label", label);
        tool.put("url", url);
        return tool;
    }
}
