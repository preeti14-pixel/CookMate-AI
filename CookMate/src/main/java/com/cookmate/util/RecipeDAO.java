package com.cookmate.util;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.cookmate.model.FavoriteRecipe;
import com.cookmate.model.SearchHistory;

public class RecipeDAO {

    /* SAVE SEARCH HISTORY */

    public static void saveSearchHistory(
            String recipeName,
            String people,
            String foodType,
            String category) {

        try {

            Connection con =
                    DBConnection.getConnection();

            String sql =
                    "INSERT INTO search_history(recipe_name, people_count, food_type, category) VALUES (?, ?, ?, ?)";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, recipeName);

            ps.setInt(2,
                    Integer.parseInt(people));

            ps.setString(3, foodType);

            ps.setString(4, category);

            ps.executeUpdate();

            con.close();

        }
        catch (Exception e) {

            e.printStackTrace();

        }
    }

    /* SAVE FAVORITE RECIPE */

    public static void saveFavoriteRecipe(
            String recipeName,
            String foodType,
            String category,
            String recipeContent) {

        try {

            Connection con =
                    DBConnection.getConnection();

            String sql =
                    "INSERT INTO favorite_recipes(recipe_name, food_type, category, recipe_content) VALUES (?, ?, ?, ?)";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, recipeName);

            ps.setString(2, foodType);

            ps.setString(3, category);

            ps.setString(4, recipeContent);

            ps.executeUpdate();

            con.close();

        }
        catch (Exception e) {

            e.printStackTrace();

        }
    }

    /* SAVE FEEDBACK */

    public static void saveFeedback(
            String recipeName,
            int rating,
            String feedback) {

        try {

            Connection con =
                    DBConnection.getConnection();

            String sql =
                    "INSERT INTO recipe_feedback(recipe_name, rating, feedback) VALUES (?, ?, ?)";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, recipeName);

            ps.setInt(2, rating);

            ps.setString(3, feedback);

            ps.executeUpdate();

            con.close();

        }
        catch (Exception e) {

            e.printStackTrace();

        }
    }

    /* GET FAVORITE RECIPES */

    public static ArrayList<FavoriteRecipe> getFavoriteRecipes() {

        ArrayList<FavoriteRecipe> list =
                new ArrayList<>();

        try {

            Connection con =
                    DBConnection.getConnection();

            String sql =
                    "SELECT * FROM favorite_recipes ORDER BY id DESC";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ResultSet rs =
                    ps.executeQuery();

            while(rs.next()) {

                FavoriteRecipe recipe =
                        new FavoriteRecipe(

                                rs.getInt("id"),

                                rs.getString("recipe_name"),

                                rs.getString("food_type"),

                                rs.getString("category"),

                                rs.getString("recipe_content"),

                                rs.getString("saved_at")
                        );

                list.add(recipe);

            }

            con.close();

        }
        catch (Exception e) {

            e.printStackTrace();

        }

        return list;
    }

    /* GET SEARCH HISTORY */

    public static ArrayList<SearchHistory> getSearchHistory() {

        ArrayList<SearchHistory> list =
                new ArrayList<>();

        try {

            Connection con =
                    DBConnection.getConnection();

            String sql =
                    "SELECT * FROM search_history ORDER BY id DESC";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ResultSet rs =
                    ps.executeQuery();

            while(rs.next()) {

                SearchHistory history =
                        new SearchHistory(

                                rs.getInt("id"),

                                rs.getString("recipe_name"),

                                rs.getInt("people_count"),

                                rs.getString("food_type"),

                                rs.getString("category"),

                                rs.getString("searched_at")
                        );

                list.add(history);

            }

            con.close();

        }
        catch (Exception e) {

            e.printStackTrace();

        }

        return list;
    }
}