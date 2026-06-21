package com.cookmate.model;

public class SearchHistory {

    private int id;
    private String recipeName;
    private int peopleCount;
    private String foodType;
    private String category;
    private String searchedAt;

    public SearchHistory(int id, String recipeName, int peopleCount,
                         String foodType, String category, String searchedAt) {
        this.id = id;
        this.recipeName = recipeName;
        this.peopleCount = peopleCount;
        this.foodType = foodType;
        this.category = category;
        this.searchedAt = searchedAt;
    }

    public int getId() {
        return id;
    }

    public String getRecipeName() {
        return recipeName;
    }

    public int getPeopleCount() {
        return peopleCount;
    }

    public String getFoodType() {
        return foodType;
    }

    public String getCategory() {
        return category;
    }

    public String getSearchedAt() {
        return searchedAt;
    }
}
//test