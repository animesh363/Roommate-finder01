package com.example;

import java.util.List;

public class MatchService {

    public static int calculateCompatibility(Student a, Student b) {
        // Use Euclidean distance across the 4 numeric attributes and convert
        // to a compatibility percentage where 100 = identical, 0 = maximally different.
        double sDiff = a.getSleepTime() - b.getSleepTime();
        double cDiff = a.getCleanliness() - b.getCleanliness();
        double stDiff = a.getStudyHours() - b.getStudyHours();
        double iDiff = a.getIntrovertLevel() - b.getIntrovertLevel();

        double distance = Math.sqrt(sDiff * sDiff + cDiff * cDiff + stDiff * stDiff + iDiff * iDiff);
        // Maximum possible distance when each attribute ranges 0..5 is sqrt( (5^2) * 4 ) = 10
        double maxDistance = 10.0;
        int score = (int) Math.round(100.0 - (distance / maxDistance) * 100.0);
        if (score < 0) score = 0;
        return score;
    }

    public static Student findBestMatch(Student newStudent, List<Student> students) {
        Student best = null;
        int bestScore = -1;

        for (Student s : students) {
            int score = calculateCompatibility(newStudent, s);
            if (score > bestScore) {
                bestScore = score;
                best = s;
            }
        }

        return best;
    }
}
