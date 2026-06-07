package com.example.strutsdemo.web.controller;

import com.example.strutsdemo.service4mvc.LayoutDemoService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class LayoutDemoController {
    private final LayoutDemoService layoutDemoService;

    public LayoutDemoController(LayoutDemoService layoutDemoService) {
        this.layoutDemoService = layoutDemoService;
    }

    @GetMapping("/tiles/products")
    public String showTilesProducts(Model model) {
        model.addAllAttributes(layoutDemoService.buildProductDashboardModel());
        return "tiles.products.dashboard";
    }

    @GetMapping("/sitemesh/products")
    public String showSiteMeshProducts(Model model) {
        model.addAllAttributes(layoutDemoService.buildProductDashboardModel());
        return "WEB-INF/jsp/layoutdemo/sitemesh/products";
    }
}
