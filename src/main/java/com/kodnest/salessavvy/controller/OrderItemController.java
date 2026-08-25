package com.kodnest.salessavvy.controller;

import org.springframework.web.bind.annotation.*;

import com.kodnest.salessavvy.entities.OrderItem;
import com.kodnest.salessavvy.services.OrderItemService;

@RestController
@RequestMapping("/api/order-items")
public class OrderItemController {

    private final OrderItemService orderItemService;

    public OrderItemController(OrderItemService orderItemService) {
        this.orderItemService = orderItemService;
    }

    @PostMapping
    public OrderItem save(@RequestBody OrderItem orderItem) {
        return orderItemService.saveOrderItem(orderItem);
    }
}