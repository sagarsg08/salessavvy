package com.kodnest.salessavvy.controller;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.*;

import com.kodnest.salessavvy.dto.PaymentResponse;
import com.kodnest.salessavvy.dto.PaymentVerficationRequest;
import com.kodnest.salessavvy.services.PaymentService;

@RestController
@RequestMapping("/api/payment")
public class PaymentController {

    @Value("${razorpay.key.id}")
    private String keyId;

    private final PaymentService paymentService;

    public PaymentController(PaymentService paymentService) {
        this.paymentService = paymentService;
    }

    @GetMapping("/key")
    public String getKey() {
        return keyId;
    }

    @PostMapping("/create/{orderId}")
    public PaymentResponse createPayment(@PathVariable String orderId) throws Exception {

        return paymentService.createPayment(orderId);

    }

    @PostMapping("/verify")
    public String verifyPayment(@RequestBody PaymentVerficationRequest request) throws Exception {

        return paymentService.verifyPayment(request);

    }

}