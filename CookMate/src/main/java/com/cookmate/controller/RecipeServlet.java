package com.cookmate.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.cookmate.util.DBConnection;
import com.cookmate.util.GeminiAPIUtil;
import com.cookmate.util.RecipeDAO;

@WebServlet("/recipe")
public class RecipeServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String recipeName = request.getParameter("recipeName");
        String people = request.getParameter("people");
        String foodType = request.getParameter("foodType");
        String category = request.getParameter("category");

        RecipeDAO.saveSearchHistory(
                recipeName,
                people,
                foodType,
                category
        );

        String aiResponse = GeminiAPIUtil.generateRecipe(
                recipeName,
                people,
                foodType,
                category
        );

        saveRecipeHistory(
                recipeName,
                foodType,
                category,
                aiResponse
        );

        request.setAttribute("recipeResult", aiResponse);
        request.setAttribute("recipeName", recipeName);
        request.setAttribute("foodType", foodType);
        request.setAttribute("category", category);

        request.getRequestDispatcher("result.jsp")
               .forward(request, response);
    }

    private void saveRecipeHistory(String recipeName,
                                   String foodType,
                                   String category,
                                   String recipeContent) {

        if(recipeName == null || recipeName.trim().isEmpty()
                || recipeContent == null || recipeContent.trim().isEmpty()
                || recipeContent.equalsIgnoreCase("null")) {
            return;
        }

        try {
            Connection con = DBConnection.getConnection();

            String sql =
                    "INSERT INTO recipe_history " +
                    "(recipe_name, food_type, category, recipe_content) " +
                    "VALUES (?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, recipeName);
            ps.setString(2, foodType);
            ps.setString(3, category);
            ps.setString(4, recipeContent);

            ps.executeUpdate();

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}