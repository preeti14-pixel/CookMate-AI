package com.cookmate.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.cookmate.util.RecipeDAO;

@WebServlet("/saveFavorite")
public class SaveFavoriteServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String recipeName = request.getParameter("recipeName");
        String foodType = request.getParameter("foodType");
        String category = request.getParameter("category");
        String recipeContent = request.getParameter("recipeContent");

        RecipeDAO.saveFavoriteRecipe(
                recipeName,
                foodType,
                category,
                recipeContent
        );

        request.setAttribute("message", "Recipe saved successfully!");
        request.getRequestDispatcher("recipe.jsp").forward(request, response);
    }
}