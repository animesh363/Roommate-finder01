package com.example;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/match-multiple")
public class MatchMultipleServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String[] names = req.getParameterValues("name");
        String[] sleeps = req.getParameterValues("sleep");
        String[] cleans = req.getParameterValues("clean");
        String[] studies = req.getParameterValues("study");
        String[] intros = req.getParameterValues("intro");

        if (names == null) {
            req.setAttribute("results", new ArrayList<MatchResult>());
            req.getRequestDispatcher("resultMultiple.jsp").forward(req, resp);
            return;
        }

        List<Student> submitted = new ArrayList<>();
        for (int i = 0; i < names.length; i++) {
            try {
                String n = names[i] == null ? "" : names[i].trim();
                int sleep = Integer.parseInt(sleeps[i]);
                int clean = Integer.parseInt(cleans[i]);
                int study = Integer.parseInt(studies[i]);
                int intro = Integer.parseInt(intros[i]);

                // clamp between 0 and 5
                sleep = Math.max(0, Math.min(5, sleep));
                clean = Math.max(0, Math.min(5, clean));
                study = Math.max(0, Math.min(5, study));
                intro = Math.max(0, Math.min(5, intro));

                Student s = new Student(n, sleep, clean, study, intro);
                submitted.add(s);
            } catch (Exception e) {
                // skip invalid row
            }
        }

        // add submitted students to DB
        StudentDB.students.addAll(submitted);

        // compute best match for each submitted student among all students (excluding itself)
        List<MatchResult> results = new ArrayList<>();
        for (Student s : submitted) {
            Student best = null;
            int bestScore = -1;
            for (Student other : StudentDB.students) {
                if (other == s) continue;
                int score = MatchService.calculateCompatibility(s, other);
                if (score > bestScore) {
                    bestScore = score;
                    best = other;
                }
            }
            String matchName = best == null ? "No match" : best.getName();
            results.add(new MatchResult(s.getName(), matchName, bestScore));
        }

        req.setAttribute("results", results);
        // forward back to index.jsp so admin can add more students and see results on home
        req.getRequestDispatcher("index.jsp").forward(req, resp);
    }
}
