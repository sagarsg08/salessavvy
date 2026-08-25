package com.kodnest.salessavvy.controller;

import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.web.bind.annotation.*;

import com.kodnest.salessavvy.dto.AuthenticationRequest;
import com.kodnest.salessavvy.dto.AuthenticationResponse;
import com.kodnest.salessavvy.entities.User;
import com.kodnest.salessavvy.repository.UserRepository;
import com.kodnest.salessavvy.security.JwtService;

@RestController
@RequestMapping("/api/auth")
public class AuthenticationController {

    private final AuthenticationManager authenticationManager;
    private final JwtService jwtService;
    private final UserRepository userRepository;

    public AuthenticationController(AuthenticationManager authenticationManager,
                                    JwtService jwtService,
                                    UserRepository userRepository) {
        this.authenticationManager = authenticationManager;
        this.jwtService = jwtService;
        this.userRepository = userRepository;
    }

    @PostMapping("/login")
    public AuthenticationResponse login(
            @RequestBody AuthenticationRequest request) {

        try {

            authenticationManager.authenticate(
                    new UsernamePasswordAuthenticationToken(
                            request.getUsername(),
                            request.getPassword()));

            User user = userRepository
                    .findByUsername(request.getUsername())
                    .orElseThrow(() -> new RuntimeException("User Not Found"));

            String token = jwtService.generateToken(request.getUsername());

            return new AuthenticationResponse(
                    token,
                    user.getUserId(),
                    user.getUsername());

        } catch (Exception e) {

            e.printStackTrace();   // <-- IMPORTANT
            throw e;

        }
    }
}