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

@WebServlet("/forgotPassword")
public class ForgotPasswordServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email =
        request.getParameter("email");

        String password =
        request.getParameter("password");

        try{

            Connection con =
            DBConnection.getConnection();

            String sql =
            "UPDATE users SET password=? WHERE email=?";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setString(1,password);
            ps.setString(2,email);

            int row =
            ps.executeUpdate();

            con.close();

            if(row > 0){

                response.sendRedirect("login.jsp");

            }else{

                response.getWriter().println(
                "Email Not Found");
            }

        }catch(Exception e){

            e.printStackTrace();

            response.getWriter().println(
            "Password Reset Failed");
        }
    }
}