package com.example;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/find-for-student")
public class FindForStudentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String[] names = req.getParameterValues("name");
        String[] sleeps = req.getParameterValues("sleep");
        String[] cleans = req.getParameterValues("clean");
        String[] studies = req.getParameterValues("study");
        String[] intros = req.getParameterValues("intro");
        String[] noises = req.getParameterValues("noise");
        String[] diets = req.getParameterValues("diet");
        String[] smokings = req.getParameterValues("smoking");
        String[] regions = req.getParameterValues("region");

        String existingIndexStr = req.getParameter("existingIndex");
        String targetIndexStr = req.getParameter("targetIndex");
        int targetIndex = -1;
        try { targetIndex = Integer.parseInt(targetIndexStr); } catch (Exception e) { }

        // If existingIndex provided, match against already saved students
        if (existingIndexStr != null) {
            try {
                int existingIndex = Integer.parseInt(existingIndexStr);
                if (existingIndex >= 0 && existingIndex < StudentDB.students.size()) {
                    Student target = StudentDB.students.get(existingIndex);
                    Student best = null;
                    int bestScore = -1;
                    for (Student other : StudentDB.students) {
                        if (other == target) continue;
                        int score = MatchService.calculateCompatibility(target, other);
                        if (score > bestScore) {
                            bestScore = score;
                            best = other;
                        }
                    }
                    req.setAttribute("student", target);
                    req.setAttribute("bestMatch", best);
                    req.setAttribute("score", best == null ? 0 : bestScore);
                    req.getRequestDispatcher("result.jsp").forward(req, resp);
                    return;
                }
            } catch (Exception ex) { /* fallthrough to form-based handling */ }
        }

        if (names == null || targetIndex < 0 || targetIndex >= names.length) {
            resp.sendRedirect("add-students.jsp");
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
                int noise = noises != null && noises.length > i ? Integer.parseInt(noises[i]) : 3;
                String diet = diets != null && diets.length > i ? diets[i] : "Vegetarian";
                int smoking = smokings != null && smokings.length > i ? Integer.parseInt(smokings[i]) : 0;
                String region = regions != null && regions.length > i ? regions[i] : "Other";

                // clamp
                sleep = Math.max(0, Math.min(5, sleep));
                clean = Math.max(0, Math.min(5, clean));
                study = Math.max(0, Math.min(5, study));
                intro = Math.max(0, Math.min(5, intro));

                Student s = new Student(n, sleep, clean, study, intro);
                s.setNoiseTolerance(noise);
                s.setDietType(diet);
                s.setSmoking(smoking);
                s.setRegion(region);
                submitted.add(s);
            } catch (Exception ex) {
                // skip invalid
            }
        }

        // add to DB
        StudentDB.students.addAll(submitted);

        Student target = submitted.get(targetIndex);

        // find best among all students excluding the target itself
        Student best = null;
        int bestScore = -1;
        for (Student other : StudentDB.students) {
            if (other == target) continue;
            int score = MatchService.calculateCompatibility(target, other);
            if (score > bestScore) {
                bestScore = score;
                best = other;
            }
        }

        req.setAttribute("student", target);
        req.setAttribute("bestMatch", best);
        req.setAttribute("score", best == null ? 0 : bestScore);

        req.getRequestDispatcher("result.jsp").forward(req, resp);
    }
}
