package com.example;

import java.io.IOException;
import java.util.UUID;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        String username = req.getParameter("username");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if ("register".equals(action)) {
            User existing = UserDB.findUser(username);
            if (existing != null) {
                req.setAttribute("error", "Username already taken!");
                req.getRequestDispatcher("login.jsp").forward(req, resp);
                return;
            }
            
            String userId = UUID.randomUUID().toString().substring(0, 8);
            User newUser = new User(userId, username, email, password);
            UserDB.addUser(newUser);
            
            HttpSession session = req.getSession();
            session.setAttribute("user", newUser);
            UserDB.currentUser = newUser;
            
            resp.sendRedirect("profile.jsp");
        } else {
            User user = UserDB.findUser(username);
            if (user != null && user.getPassword().equals(password)) {
                HttpSession session = req.getSession();
                session.setAttribute("user", user);
                UserDB.currentUser = user;
                resp.sendRedirect("home.jsp");
            } else {
                req.setAttribute("error", "Invalid credentials!");
                req.getRequestDispatcher("login.jsp").forward(req, resp);
            }
        }
    }
}
