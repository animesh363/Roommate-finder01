package com.example;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/admin-login")
public class AdminLoginServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        // Simple hardcoded warden credentials (in production, use a database)
        if ("warden".equals(username) && "warden123".equals(password)) {
            // Set session
            request.getSession().setAttribute("warden", username);
            response.sendRedirect("admin-dashboard.jsp");
        } else {
            // Login failed
            response.sendRedirect("admin-login.jsp?error=invalid");
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doPost(request, response);
    }
}
