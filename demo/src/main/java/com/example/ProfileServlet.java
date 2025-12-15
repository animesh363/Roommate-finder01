package com.example;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/profile-update")
public class ProfileServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        try {
            int sleep = Integer.parseInt(req.getParameter("sleep"));
            int clean = Integer.parseInt(req.getParameter("cleanliness"));
            int study = Integer.parseInt(req.getParameter("studyHours"));
            int intro = Integer.parseInt(req.getParameter("introvertLevel"));
            int smoking = Integer.parseInt(req.getParameter("smoking"));
            int noise = Integer.parseInt(req.getParameter("noise"));
            int guestFreq = Integer.parseInt(req.getParameter("guestFrequency"));
            String bio = req.getParameter("bio");
            String region = req.getParameter("region");
            String diet = req.getParameter("dietType");

            user.setSleep(Math.max(0, Math.min(5, sleep)));
            user.setCleanliness(Math.max(0, Math.min(5, clean)));
            user.setStudyHours(Math.max(0, Math.min(5, study)));
            user.setIntrovertLevel(Math.max(0, Math.min(5, intro)));
            user.setSmoking(Math.max(0, Math.min(1, smoking)));
            user.setNoise(Math.max(0, Math.min(5, noise)));
            user.setGuestFrequency(Math.max(0, Math.min(5, guestFreq)));
            user.setBio(bio != null ? bio : "");
            user.setRegion(region != null ? region : "Other");
            user.setDietType(diet != null ? diet : "Vegetarian");

            session.setAttribute("user", user);
            resp.sendRedirect("profile.jsp?success=1");
        } catch (Exception e) {
            resp.sendRedirect("profile.jsp?error=1");
        }
    }
}
