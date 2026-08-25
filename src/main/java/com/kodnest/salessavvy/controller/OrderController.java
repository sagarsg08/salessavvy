package com.kodnest.salessavvy.controller;

import java.util.List;

import org.springframework.web.bind.annotation.*;

import com.kodnest.salessavvy.entities.Order;
import com.kodnest.salessavvy.services.OrderService;

@RestController
@RequestMapping("/api/orders")
@CrossOrigin(origins = "http://localhost:5173")
public class OrderController {

    private final OrderService orderService;

    public OrderController(OrderService orderService) {
        this.orderService = orderService;
    }

    // Get all orders of a user
    @GetMapping("/{userId}")
    public List<Order> getOrders(@PathVariable Integer userId) {

        return orderService.getOrdersByUser(userId);

    }

    // Get a single order
    @GetMapping("/order/{orderId}")
    public Order getOrder(@PathVariable String orderId) {

        return orderService.getOrderById(orderId);

    }

}