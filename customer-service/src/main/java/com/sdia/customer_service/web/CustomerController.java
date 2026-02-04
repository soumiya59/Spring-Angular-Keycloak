package com.sdia.customer_service.web;

import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

@RestController
public class CustomerController {

    @GetMapping("/customers")
    @PreAuthorize("hasAuthority('USER')")
    public Map<String, Object> customers(Authentication authentication) {
        return Map.of(
                "name", "Mohamed",
                "email", "mohamed@gmail.com",
                "principal", authentication.getName()
        );
    }
}
