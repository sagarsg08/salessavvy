package com.kodnest.salessavvy.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.kodnest.salessavvy.entities.User;
import com.kodnest.salessavvy.services.UserServices;

@RestController
@RequestMapping("/api/users")
public class UserController {

    private UserServices userService;

    public UserController(UserServices userService) {
        this.userService = userService;
    }

    @PostMapping("/register")
    public ResponseEntity<String> registerUser(@RequestBody User user) {

        String response = userService.registerUser(user);

        return ResponseEntity.ok(response);
    }
}
