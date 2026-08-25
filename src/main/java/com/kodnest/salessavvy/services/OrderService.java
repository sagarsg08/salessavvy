package com.kodnest.salessavvy.services;

import java.util.List;

import org.springframework.stereotype.Service;

import com.kodnest.salessavvy.entities.Order;
import com.kodnest.salessavvy.entities.User;
import com.kodnest.salessavvy.repository.OrderRepository;
import com.kodnest.salessavvy.repository.UserRepository;

@Service
public class OrderService {

    private final OrderRepository orderRepository;
    private final UserRepository userRepository;

    public OrderService(OrderRepository orderRepository,
                        UserRepository userRepository) {

        this.orderRepository = orderRepository;
        this.userRepository = userRepository;
    }

    public List<Order> getOrdersByUser(Integer userId) {

        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        return orderRepository.findByUser(user);
    }

    public Order getOrderById(String orderId) {

        return orderRepository.findById(orderId)
                .orElseThrow(() -> new RuntimeException("Order not found"));
    }
}