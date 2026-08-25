package com.kodnest.salessavvy.services;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import com.kodnest.salessavvy.entities.Product;
import com.kodnest.salessavvy.repository.ProductRepository;

@Service
public class ProductService {

    private final ProductRepository productRepository;

    @Value("${file.upload-dir}")
    private String uploadDir;

    public ProductService(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }

    public String addProduct(Product product) {

        Optional<Product> existingProduct =
                productRepository.findByName(product.getName());

        if (existingProduct.isPresent()) {
            return "Product already exists!";
        }

        productRepository.save(product);

        return "Product Added Successfully";
    }

    public List<Product> getAllProducts() {
        return productRepository.findAll();
    }

    public Product getProductById(Integer id) {
        return productRepository.findById(id).orElse(null);
    }

    public String updateProduct(Integer id, Product updatedProduct) {

        Optional<Product> optionalProduct = productRepository.findById(id);

        if (optionalProduct.isEmpty()) {
            return "Product Not Found";
        }

        Product existingProduct = optionalProduct.get();

        existingProduct.setName(updatedProduct.getName());
        existingProduct.setDescription(updatedProduct.getDescription());
        existingProduct.setPrice(updatedProduct.getPrice());
        existingProduct.setStock(updatedProduct.getStock());
        existingProduct.setBrand(updatedProduct.getBrand());
        existingProduct.setIsActive(updatedProduct.getIsActive());
        existingProduct.setCategory(updatedProduct.getCategory());

        productRepository.save(existingProduct);

        return "Product Updated Successfully";
    }

    public String deleteProduct(Integer id) {

        if (productRepository.existsById(id)) {
            productRepository.deleteById(id);
            return "Product Deleted Successfully";
        }

        return "Product Not Found";
    }

    public String uploadImage(Integer productId, MultipartFile file) throws IOException {

        Optional<Product> optionalProduct = productRepository.findById(productId);

        if (optionalProduct.isEmpty()) {
            return "Product Not Found";
        }

        Product product = optionalProduct.get();

        File directory = new File(uploadDir);

        if (!directory.exists()) {
            directory.mkdirs();
        }

        String fileName = UUID.randomUUID() + "_" + file.getOriginalFilename();

        Path filePath = Paths.get(uploadDir, fileName);

        Files.copy(file.getInputStream(), filePath, StandardCopyOption.REPLACE_EXISTING);

        product.setImageUrl(fileName);

        productRepository.save(product);

        return "Image Uploaded Successfully";
    }

}