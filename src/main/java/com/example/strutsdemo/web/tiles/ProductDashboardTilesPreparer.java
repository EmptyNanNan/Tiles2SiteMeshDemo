package com.example.strutsdemo.web.tiles;

import org.apache.tiles.AttributeContext;
import org.apache.tiles.preparer.ViewPreparer;
import org.apache.tiles.request.Request;
import org.springframework.stereotype.Component;

@Component
public class ProductDashboardTilesPreparer implements ViewPreparer {

    @Override
    public void execute(Request request, AttributeContext attributeContext) {
        request.getContext("request").put("tilesPreparedMessage", "Tiles Preparer 注入的页面提示");
    }
}
