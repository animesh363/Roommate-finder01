package com.example;

public class MatchResult {
    private String studentName;
    private String matchName;
    private int score;
    private String profilePicture;
    private String bio;

    public MatchResult(String studentName, String matchName, int score) {
        this.studentName = studentName;
        this.matchName = matchName;
        this.score = score;
        this.profilePicture = "https://api.dicebear.com/7.x/avataaars/svg?seed=" + matchName;
        this.bio = "";
    }

    public MatchResult(String studentName, String matchName, int score, String profilePicture, String bio) {
        this.studentName = studentName;
        this.matchName = matchName;
        this.score = score;
        this.profilePicture = profilePicture;
        this.bio = bio;
    }

    public String getStudentName() { return studentName; }
    public String getMatchName() { return matchName; }
    public int getScore() { return score; }
    public String getProfilePicture() { return profilePicture; }
    public String getBio() { return bio; }
}
