package com.kodnest.salessavvy.controller;

import java.math.BigDecimal;

import org.springframework.web.bind.annotation.*;

import com.kodnest.salessavvy.entities.Order;
import com.kodnest.salessavvy.services.CheckoutService;

@RestController
@RequestMapping("/api/checkout")
public class CheckoutController {

    private final CheckoutService checkoutService;

    public CheckoutController(CheckoutService checkoutService) {
        this.checkoutService = checkoutService;
    }

    // Calculate Cart Total
    @GetMapping("/{userId}")
    public BigDecimal getTotal(@PathVariable Integer userId) {
        return checkoutService.calculateTotal(userId);
    }

    // Place Order
    @PostMapping("/place-order/{userId}")
    public Order placeOrder(@PathVariable Integer userId) {
        return checkoutService.placeOrder(userId);
    }

}