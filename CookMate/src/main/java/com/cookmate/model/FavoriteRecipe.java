package com.cookmate.model;

public class FavoriteRecipe {

    private int id;
    private String recipeName;
    private String foodType;
    private String category;
    private String recipeContent;
    private String savedAt;

    public FavoriteRecipe(int id, String recipeName, String foodType,
                          String category, String recipeContent, String savedAt) {
        this.id = id;
        this.recipeName = recipeName;
        this.foodType = foodType;
        this.category = category;
        this.recipeContent = recipeContent;
        this.savedAt = savedAt;
    }

    public int getId() {
        return id;
    }

    public String getRecipeName() {
        return recipeName;
    }

    public String getFoodType() {
        return foodType;
    }

    public String getCategory() {
        return category;
    }

    public String getRecipeContent() {
        return recipeContent;
    }

    public String getSavedAt() {
        return savedAt;
    }
}