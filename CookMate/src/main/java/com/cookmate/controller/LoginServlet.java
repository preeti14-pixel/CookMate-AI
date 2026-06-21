package com.cookmate.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.cookmate.util.DBConnection;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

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
            "SELECT * FROM users WHERE email=? AND password=?";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setString(1,email);
            ps.setString(2,password);

            ResultSet rs =
            ps.executeQuery();

            if(rs.next()){

                HttpSession session =
                request.getSession();

                session.setAttribute(
                "userName",
                rs.getString("name"));

                session.setAttribute(
                "userEmail",
                rs.getString("email"));

                response.sendRedirect("index.jsp");

            }else{

                response.getWriter().println(
                "Invalid Email or Password");
            }

            con.close();

        }catch(Exception e){

            e.printStackTrace();

            response.getWriter().println(
            "Login Failed");
        }
    }
}