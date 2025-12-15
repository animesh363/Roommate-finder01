package com.example;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/save-students")
public class SaveStudentsServlet extends HttpServlet {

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

        if (names == null) {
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

        StudentDB.students.addAll(submitted);

        resp.sendRedirect("add-students.jsp");
    }
}
