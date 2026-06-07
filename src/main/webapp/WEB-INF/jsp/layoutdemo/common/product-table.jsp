<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<div class="demo-stats">
    <c:forEach var="stat" items="${dashboardStats}">
        <div class="demo-stat">
            <span>${stat.label}</span>
            <strong>${stat.value}</strong>
        </div>
    </c:forEach>
</div>
<table class="demo-table">
    <thead>
    <tr>
        <th>编码</th>
        <th>商品</th>
        <th>分类</th>
        <th>价格</th>
        <th>状态</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="product" items="${products}">
        <tr>
            <td>${product.code}</td>
            <td>${product.name}</td>
            <td>${product.category}</td>
            <td>${product.price}</td>
            <td>${product.status}</td>
        </tr>
    </c:forEach>
    </tbody>
</table>
