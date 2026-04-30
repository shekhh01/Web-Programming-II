package com.example.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.example.dto.ProductDTO;

import java.util.ArrayList;
import java.util.List;

@RestController
@RequestMapping("/api/admin/products")
public class AdminProductController {

    private List<ProductDTO> products = new ArrayList<>();

    @PostMapping
    public ResponseEntity<String> addProduct(@RequestBody ProductDTO product) {
        if (product.getId() == null) {
            product.setId((long) (products.size() + 1));
        }
        products.add(product);
        return ResponseEntity.ok("Product '" + product.getName() + "' added successfully. Total products: " + products.size());
    }
}
