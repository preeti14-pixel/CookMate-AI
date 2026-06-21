package com.cookmate.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/adminLogin")
public class AdminLoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String username =
        request.getParameter("username");

        String password =
        request.getParameter("password");

        if(username.equals("Preeti")
           && password.equals("***")){

            HttpSession session =
            request.getSession();

            session.setAttribute(
            "admin",
            "true");

            response.sendRedirect(
            "adminDashboard.jsp");

        }else{

            request.setAttribute(
            "error",
            "Invalid Admin Credentials");

            request.getRequestDispatcher(
            "adminLogin.jsp")
            .forward(request,response);
        }
    }
}