package com.cookmate.controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.cookmate.model.FavoriteRecipe;
import com.cookmate.util.RecipeDAO;

@WebServlet("/favorites")
public class FavoriteRecipeServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        ArrayList<FavoriteRecipe> favorites =
                RecipeDAO.getFavoriteRecipes();

        request.setAttribute("favorites", favorites);

        request.getRequestDispatcher("favorites.jsp")
               .forward(request, response);
    }
}