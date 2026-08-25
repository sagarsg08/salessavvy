package com.kodnest.salessavvy.services;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.kodnest.salessavvy.entities.Category;
import com.kodnest.salessavvy.repository.CategoryRepository;

@Service
public class CategoryService {

    private final CategoryRepository categoryRepository;

    public CategoryService(CategoryRepository categoryRepository) {
        this.categoryRepository = categoryRepository;
    }

    // Add Category
    public String addCategory(Category category) {

        Optional<Category> existing =
                categoryRepository.findByName(category.getName());

        if (existing.isPresent()) {
            return "Category already exists!";
        }

        categoryRepository.save(category);

        return "Category Added Successfully";
    }

    // Get All Categories
    public List<Category> getAllCategories() {
        return categoryRepository.findAll();
    }

    // Get Category By Id
    public Category getCategoryById(Integer id) {
        return categoryRepository.findById(id).orElse(null);
    }

    // Update Category
    public String updateCategory(Integer id, Category updatedCategory) {

        Optional<Category> optionalCategory =
                categoryRepository.findById(id);

        if (optionalCategory.isEmpty()) {
            return "Category Not Found";
        }

        Category existingCategory = optionalCategory.get();

        existingCategory.setName(updatedCategory.getName());
        existingCategory.setDescription(updatedCategory.getDescription());

        categoryRepository.save(existingCategory);

        return "Category Updated Successfully";
    }

    // Delete Category
    public String deleteCategory(Integer id) {

        if (categoryRepository.existsById(id)) {
            categoryRepository.deleteById(id);
            return "Category Deleted Successfully";
        }

        return "Category Not Found";
    }

}