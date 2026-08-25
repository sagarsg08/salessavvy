package com.kodnest.salessavvy.dto;

import java.math.BigDecimal;

public class PaymentResponse {

    private String razorpayOrderId;
    private BigDecimal amount;
    private String currency;

    public PaymentResponse() {
    }

    public PaymentResponse(String razorpayOrderId, BigDecimal amount, String currency) {
        this.razorpayOrderId = razorpayOrderId;
        this.amount = amount;
        this.currency = currency;
    }

    public String getRazorpayOrderId() {
        return razorpayOrderId;
    }

    public void setRazorpayOrderId(String razorpayOrderId) {
        this.razorpayOrderId = razorpayOrderId;
    }

    public BigDecimal getAmount() {
        return amount;
    }

    public void setAmount(BigDecimal amount) {
        this.amount = amount;
    }

    public String getCurrency() {
        return currency;
    }

    public void setCurrency(String currency) {
        this.currency = currency;
    }
}