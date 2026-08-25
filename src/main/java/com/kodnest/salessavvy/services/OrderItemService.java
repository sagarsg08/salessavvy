package com.kodnest.salessavvy.services;

import org.springframework.stereotype.Service;

import com.kodnest.salessavvy.entities.OrderItem;
import com.kodnest.salessavvy.repository.OrderItemRepository;

@Service
public class OrderItemService {

    private final OrderItemRepository orderItemRepository;

    public OrderItemService(OrderItemRepository orderItemRepository) {
        this.orderItemRepository = orderItemRepository;
    }

    public OrderItem saveOrderItem(OrderItem orderItem) {
        return orderItemRepository.save(orderItem);
    }
}