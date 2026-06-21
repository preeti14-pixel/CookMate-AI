package com.cookmate.controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.cookmate.model.SearchHistory;
import com.cookmate.util.RecipeDAO;

@WebServlet("/history")
public class HistoryServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        ArrayList<SearchHistory> historyList =
                RecipeDAO.getSearchHistory();

        request.setAttribute("historyList",
                             historyList);

        request.getRequestDispatcher("history.jsp")
               .forward(request, response);
    }
}