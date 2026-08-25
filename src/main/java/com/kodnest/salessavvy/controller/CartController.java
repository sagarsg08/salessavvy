package com.kodnest.salessavvy.controller;

import java.util.List;

import org.springframework.web.bind.annotation.*;

import com.kodnest.salessavvy.entities.CartItem;
import com.kodnest.salessavvy.entities.User;
import com.kodnest.salessavvy.services.CartService;

@RestController
@RequestMapping("/api/cart")
public class CartController {

    private final CartService cartService;

    public CartController(CartService cartService) {
        this.cartService = cartService;
    }

    @PostMapping
    public String addToCart(@RequestBody CartItem cartItem) {

        return cartService.addToCart(cartItem);

    }

    @PostMapping("/view")
    public List<CartItem> viewCart(@RequestBody User user) {

        return cartService.getCart(user);

    }

    @DeleteMapping("/{id}")
    public String removeItem(@PathVariable Integer id) {

        return cartService.removeItem(id);

    }

    @PutMapping("/increase/{id}")
    public String increaseQuantity(@PathVariable Integer id) {

        return cartService.increaseQuantity(id);

    }

    @PutMapping("/decrease/{id}")
    public String decreaseQuantity(@PathVariable Integer id) {

        return cartService.decreaseQuantity(id);

    }

}