package com.example;

import java.util.ArrayList;
import java.util.List;

public class UserDB {
    public static List<User> users = new ArrayList<>();
    public static User currentUser = null;

    static {
        // Add demo users
        User u1 = new User("1", "alice", "alice@example.com", "pass123");
        u1.setSleep(4);
        u1.setCleanliness(4);
        u1.setStudyHours(3);
        u1.setIntrovertLevel(2);
        u1.setBio("Love quiet and organized spaces! Night owl here 🦉");
        u1.setRegion("Maharashtra");
        u1.setDietType("Vegetarian");
        u1.setSmoking(0);
        u1.setNoise(2);
        u1.setGuestFrequency(1);
        
        User u2 = new User("2", "bob", "bob@example.com", "pass123");
        u2.setSleep(5);
        u2.setCleanliness(3);
        u2.setStudyHours(4);
        u2.setIntrovertLevel(4);
        u2.setBio("Early bird, introverted, loves reading 📚");
        u2.setRegion("Karnataka");
        u2.setDietType("Non-Vegetarian");
        u2.setSmoking(0);
        u2.setNoise(1);
        u2.setGuestFrequency(2);
        
        User u3 = new User("3", "charlie", "charlie@example.com", "pass123");
        u3.setSleep(3);
        u3.setCleanliness(5);
        u3.setStudyHours(2);
        u3.setIntrovertLevel(1);
        u3.setBio("Party lover, social butterfly! Keep it clean tho 🧹");
        u3.setRegion("Delhi");
        u3.setDietType("Vegetarian");
        u3.setSmoking(0);
        u3.setNoise(4);
        u3.setGuestFrequency(4);
        
        users.add(u1);
        users.add(u2);
        users.add(u3);
    }

    public static User findUser(String username) {
        for (User u : users) {
            if (u.getUsername().equals(username)) {
                return u;
            }
        }
        return null;
    }

    public static User findUserById(String userId) {
        for (User u : users) {
            if (u.getUserId().equals(userId)) {
                return u;
            }
        }
        return null;
    }

    public static void addUser(User user) {
        users.add(user);
    }
}
