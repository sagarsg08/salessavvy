package com.kodnest.salessavvy.services;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.kodnest.salessavvy.entities.CartItem;
import com.kodnest.salessavvy.entities.User;
import com.kodnest.salessavvy.repository.CartRepository;

@Service
public class CartService {

    private final CartRepository cartRepository;

    public CartService(CartRepository cartRepository) {
        this.cartRepository = cartRepository;
    }

    public String addToCart(CartItem cartItem) {

        Integer userId = cartItem.getUser().getUserId();
        Integer productId = cartItem.getProduct().getProductId();

        Optional<CartItem> existingCartItem =
                cartRepository.findByUserUserIdAndProductProductId(userId, productId);

        if (existingCartItem.isPresent()) {

            CartItem item = existingCartItem.get();

            item.setQuantity(item.getQuantity() + cartItem.getQuantity());

            cartRepository.save(item);

            return "Product Quantity Updated";
        }

        cartRepository.save(cartItem);

        return "Product Added To Cart";
    }

    public List<CartItem> getCart(User user) {

        return cartRepository.findByUser(user);

    }

    public String removeItem(Integer cartItemId) {

        if (cartRepository.existsById(cartItemId)) {

            cartRepository.deleteById(cartItemId);

            return "Item Removed Successfully";
        }

        return "Cart Item Not Found";
    }

    public String increaseQuantity(Integer cartItemId) {

        Optional<CartItem> optional = cartRepository.findById(cartItemId);

        if (optional.isPresent()) {

            CartItem item = optional.get();

            item.setQuantity(item.getQuantity() + 1);

            cartRepository.save(item);

            return "Quantity Increased";
        }

        return "Cart Item Not Found";
    }

    public String decreaseQuantity(Integer cartItemId) {

        Optional<CartItem> optional = cartRepository.findById(cartItemId);

        if (optional.isPresent()) {

            CartItem item = optional.get();

            if (item.getQuantity() > 1) {

                item.setQuantity(item.getQuantity() - 1);

                cartRepository.save(item);

                return "Quantity Decreased";
            }

            cartRepository.delete(item);

            return "Item Removed";
        }

        return "Cart Item Not Found";
    }

}