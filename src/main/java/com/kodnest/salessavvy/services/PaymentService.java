package com.kodnest.salessavvy.services;

import java.math.BigDecimal;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

import org.json.JSONObject;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import com.kodnest.salessavvy.dto.PaymentResponse;
import com.kodnest.salessavvy.dto.PaymentVerficationRequest;
import com.kodnest.salessavvy.entities.Order;
import com.kodnest.salessavvy.entities.OrderStatus;
import com.kodnest.salessavvy.entities.Payment;
import com.kodnest.salessavvy.entities.PaymentStatus;
import com.kodnest.salessavvy.repository.OrderRepository;
import com.kodnest.salessavvy.repository.PaymentRepository;
import com.razorpay.RazorpayClient;

@Service
public class PaymentService {

    @Value("${razorpay.key.id}")
    private String keyId;

    @Value("${razorpay.key.secret}")
    private String keySecret;

    private final PaymentRepository paymentRepository;
    private final OrderRepository orderRepository;

    public PaymentService(PaymentRepository paymentRepository,
                          OrderRepository orderRepository) {

        this.paymentRepository = paymentRepository;
        this.orderRepository = orderRepository;

    }

    public PaymentResponse createPayment(String orderId) throws Exception {

        Order order = orderRepository.findById(orderId)
                .orElseThrow(() -> new RuntimeException("Order not found"));

        RazorpayClient razorpay = new RazorpayClient(keyId, keySecret);

        JSONObject request = new JSONObject();

        request.put(
                "amount",
                order.getTotalAmount()
                        .multiply(new BigDecimal("100"))
                        .intValue()
        );

        request.put("currency", "INR");
        request.put("receipt", order.getOrderId());

        com.razorpay.Order razorpayOrder = razorpay.orders.create(request);

        Payment payment = new Payment();

        payment.setOrder(order);
        payment.setAmount(order.getTotalAmount());
        payment.setRazorpayOrderId(razorpayOrder.get("id").toString());
        payment.setStatus(PaymentStatus.PENDING);

        paymentRepository.save(payment);

        return new PaymentResponse(
                payment.getRazorpayOrderId(),
                payment.getAmount(),
                "INR"
        );

    }

    public String verifyPayment(PaymentVerficationRequest request) throws Exception {

        Payment payment = paymentRepository
                .findByRazorpayOrderId(request.getRazorpayOrderId())
                .orElseThrow(() -> new RuntimeException("Payment not found"));

        String data =
                request.getRazorpayOrderId()
                        + "|"
                        + request.getRazorpayPaymentId();

        Mac sha256 = Mac.getInstance("HmacSHA256");

        SecretKeySpec secretKey =
                new SecretKeySpec(
                        keySecret.getBytes(),
                        "HmacSHA256"
                );

        sha256.init(secretKey);

        byte[] hash = sha256.doFinal(data.getBytes());

        StringBuilder generatedSignature = new StringBuilder();

        for (byte b : hash) {

            generatedSignature.append(
                    String.format("%02x", b)
            );

        }

        if (!generatedSignature.toString()
                .equals(request.getRazorpaySignature())) {

            throw new RuntimeException("Invalid Signature");

        }

        payment.setRazorpayPaymentId(
                request.getRazorpayPaymentId()
        );

        payment.setRazorpaySignature(
                request.getRazorpaySignature()
        );

        payment.setStatus(PaymentStatus.SUCCESS);

        paymentRepository.save(payment);

        Order order = payment.getOrder();

        order.setStatus(OrderStatus.PAID);

        orderRepository.save(order);

        return "Payment Verified Successfully";

    }

}