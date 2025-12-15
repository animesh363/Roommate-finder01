package com.example;

public class Student {
    private String name;
    private int sleepTime;
    private int cleanliness;
    private int studyHours;
    private int introvertLevel;
    // optional extended fields
    private int noiseTolerance = 3;
    private String dietType = "Vegetarian";
    private int smoking = 0;
    private String region = "Other";

    public Student(String name, int sleepTime, int cleanliness, int studyHours, int introvertLevel) {
        this.name = name;
        this.sleepTime = sleepTime;
        this.cleanliness = cleanliness;
        this.studyHours = studyHours;
        this.introvertLevel = introvertLevel;
    }

    public String getName() { return name; }
    public int getSleepTime() { return sleepTime; }
    public int getCleanliness() { return cleanliness; }
    public int getStudyHours() { return studyHours; }
    public int getIntrovertLevel() { return introvertLevel; }

    public int getNoiseTolerance() { return noiseTolerance; }
    public String getDietType() { return dietType; }
    public int getSmoking() { return smoking; }
    public String getRegion() { return region; }

    public void setNoiseTolerance(int noiseTolerance) { this.noiseTolerance = noiseTolerance; }
    public void setDietType(String dietType) { this.dietType = dietType; }
    public void setSmoking(int smoking) { this.smoking = smoking; }
    public void setRegion(String region) { this.region = region; }
}
