package com.kodnest.salessavvy.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.kodnest.salessavvy.entities.CartItem;
import com.kodnest.salessavvy.entities.User;

@Repository
public interface CartRepository extends JpaRepository<CartItem, Integer> {

    List<CartItem> findByUser(User user);

    List<CartItem> findByUserUserId(Integer userId);

    void deleteAllByUser(User user);

    Optional<CartItem> findByUserUserIdAndProductProductId(Integer userId, Integer productId);

}