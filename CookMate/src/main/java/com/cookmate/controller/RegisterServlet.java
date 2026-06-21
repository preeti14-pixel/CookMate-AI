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

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String name =
        request.getParameter("name");

        String mobile =
        request.getParameter("mobile");

        String email =
        request.getParameter("email");

        String password =
        request.getParameter("password");

        try{

            Connection con =
            DBConnection.getConnection();

            String sql =
            "INSERT INTO users(name,mobile,email,password) VALUES(?,?,?,?)";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setString(1,name);
            ps.setString(2,mobile);
            ps.setString(3,email);
            ps.setString(4,password);

            ps.executeUpdate();

            con.close();

            response.sendRedirect("login.jsp");

        }catch(Exception e){

            e.printStackTrace();

            response.getWriter().println("Registration Failed");
        }
    }
}