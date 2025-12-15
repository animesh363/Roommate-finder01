package com.example;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/find-match")
public class MatchAdvancedServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        List<MatchResult> results = new ArrayList<>();
        
        for (User other : UserDB.users) {
            if (other.getUserId().equals(user.getUserId())) {
                continue;
            }
            
            int score = calculateCompatibility(user, other);
            results.add(new MatchResult(
                user.getUsername(),
                other.getUsername(),
                score,
                other.getProfilePicture(),
                other.getBio()
            ));
        }

        // Sort by score descending
        results.sort((a, b) -> Integer.compare(b.getScore(), a.getScore()));

        req.setAttribute("results", results);
        req.setAttribute("currentUser", user);
        req.getRequestDispatcher("matches.jsp").forward(req, resp);
    }

    private int calculateCompatibility(User u1, User u2) {
        int diff = Math.abs(u1.getSleep() - u2.getSleep()) +
                   Math.abs(u1.getCleanliness() - u2.getCleanliness()) +
                   Math.abs(u1.getStudyHours() - u2.getStudyHours()) +
                   Math.abs(u1.getIntrovertLevel() - u2.getIntrovertLevel()) +
                   Math.abs(u1.getNoise() - u2.getNoise()) +
                   Math.abs(u1.getGuestFrequency() - u2.getGuestFrequency());
        
        // Add penalties for incompatible preferences
        int penalty = 0;
        
        // Diet type compatibility
        if (!u1.getDietType().equals(u2.getDietType())) {
            penalty += 5;
        }
        
        // Smoking compatibility
        if (u1.getSmoking() != u2.getSmoking()) {
            penalty += 10;
        }
        
        // Region preference (nice to have, not blocking)
        if (!u1.getRegion().equals(u2.getRegion())) {
            penalty += 2;
        }
        
        return Math.max(0, 100 - (diff * 4) - penalty);
    }
}
