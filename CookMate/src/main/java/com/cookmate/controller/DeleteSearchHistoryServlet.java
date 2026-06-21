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

@WebServlet("/deleteSearchHistory")
public class DeleteSearchHistoryServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String id =
        request.getParameter("id");

        try {

            Connection con =
            DBConnection.getConnection();

            String sql =
            "DELETE FROM search_history WHERE id=?";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setInt(1,
            Integer.parseInt(id));

            ps.executeUpdate();

            con.close();

        } catch (Exception e) {

            e.printStackTrace();
        }

        response.sendRedirect(
        request.getContextPath()
        + "/searchHistory.jsp");
    }
}