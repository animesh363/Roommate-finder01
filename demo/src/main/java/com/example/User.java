package com.example;

public class User {
    private String userId;
    private String username;
    private String email;
    private String password;
    private String profilePicture;
    private int sleep;
    private int cleanliness;
    private int studyHours;
    private int introvertLevel;
    private String bio;
    private String region;
    private String dietType;
    private int smoking;
    private int noise;
    private int guestFrequency;

    public User(String userId, String username, String email, String password) {
        this.userId = userId;
        this.username = username;
        this.email = email;
        this.password = password;
        this.profilePicture = "https://api.dicebear.com/7.x/avataaars/svg?seed=" + username;
        this.sleep = 3;
        this.cleanliness = 3;
        this.studyHours = 3;
        this.introvertLevel = 3;
        this.bio = "Welcome to my profile!";
        this.region = "Other";
        this.dietType = "Vegetarian";
        this.smoking = 0;
        this.noise = 3;
        this.guestFrequency = 2;
    }

    // Getters
    public String getUserId() { return userId; }
    public String getUsername() { return username; }
    public String getEmail() { return email; }
    public String getPassword() { return password; }
    public String getProfilePicture() { return profilePicture; }
    public int getSleep() { return sleep; }
    public int getCleanliness() { return cleanliness; }
    public int getStudyHours() { return studyHours; }
    public int getIntrovertLevel() { return introvertLevel; }
    public String getBio() { return bio; }
    public String getRegion() { return region; }
    public String getDietType() { return dietType; }
    public int getSmoking() { return smoking; }
    public int getNoise() { return noise; }
    public int getGuestFrequency() { return guestFrequency; }

    // Setters
    public void setProfilePicture(String profilePicture) { this.profilePicture = profilePicture; }
    public void setSleep(int sleep) { this.sleep = sleep; }
    public void setCleanliness(int cleanliness) { this.cleanliness = cleanliness; }
    public void setStudyHours(int studyHours) { this.studyHours = studyHours; }
    public void setIntrovertLevel(int introvertLevel) { this.introvertLevel = introvertLevel; }
    public void setBio(String bio) { this.bio = bio; }
    public void setRegion(String region) { this.region = region; }
    public void setDietType(String dietType) { this.dietType = dietType; }
    public void setSmoking(int smoking) { this.smoking = smoking; }
    public void setNoise(int noise) { this.noise = noise; }
    public void setGuestFrequency(int guestFrequency) { this.guestFrequency = guestFrequency; }
}
