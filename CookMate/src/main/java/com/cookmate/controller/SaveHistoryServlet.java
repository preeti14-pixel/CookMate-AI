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

@WebServlet("/saveHistory")
public class SaveHistoryServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String recipeName = request.getParameter("recipeName");
        String foodType = request.getParameter("foodType");
        String category = request.getParameter("category");
        String recipeContent = request.getParameter("recipeContent");

        if(recipeName == null || recipeName.trim().isEmpty()
                || recipeName.equalsIgnoreCase("null")
                || recipeContent == null || recipeContent.trim().isEmpty()
                || recipeContent.equalsIgnoreCase("null")) {

            response.sendRedirect(request.getContextPath() + "/recipe.jsp");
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

        response.sendRedirect(request.getContextPath() + "/history.jsp");
    }
}