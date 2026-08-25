package com.kodnest.salessavvy.controller;

import java.util.List;

import org.springframework.web.bind.annotation.*;

import com.kodnest.salessavvy.entities.Category;
import com.kodnest.salessavvy.services.CategoryService;

@RestController
@RequestMapping("/api/categories")
public class CatogeryController {

    private final CategoryService categoryService;

    public CatogeryController(CategoryService categoryService) {
        this.categoryService = categoryService;
    }

    @PostMapping
    public String addCategory(@RequestBody Category category) {
        return categoryService.addCategory(category);
    }

    @GetMapping
    public List<Category> getAllCategories() {
        return categoryService.getAllCategories();
    }

    @GetMapping("/{id}")
    public Category getCategoryById(@PathVariable Integer id) {
        return categoryService.getCategoryById(id);
    }

    @PutMapping("/{id}")
    public String updateCategory(@PathVariable Integer id,
                                 @RequestBody Category category) {
        return categoryService.updateCategory(id, category);
    }

    @DeleteMapping("/{id}")
    public String deleteCategory(@PathVariable Integer id) {
        return categoryService.deleteCategory(id);
    }
}