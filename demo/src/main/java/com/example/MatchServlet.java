package com.example;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
public class MatchServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String name = req.getParameter("name");
        int sleep = Integer.parseInt(req.getParameter("sleep"));
        int clean = Integer.parseInt(req.getParameter("clean"));
        int study = Integer.parseInt(req.getParameter("study"));
        int intro = Integer.parseInt(req.getParameter("intro"));

        Student newStudent = new Student(name, sleep, clean, study, intro);

        Student bestMatch = MatchService.findBestMatch(newStudent, StudentDB.students);

        StudentDB.students.add(newStudent);

        req.setAttribute("student", newStudent);
        req.setAttribute("bestMatch", bestMatch);
        req.setAttribute("score", 
            bestMatch == null ? 0 : MatchService.calculateCompatibility(newStudent, bestMatch)
        );

        req.getRequestDispatcher("result.jsp").forward(req, resp);
    }
}
