<%@ page import="com.example.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String success = request.getParameter("success");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile - Roommate Matcher</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f5f7fa; color: #333; }
        
        nav { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 15px 40px; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
        nav h1 { color: white; font-size: 1.8em; }
        nav .nav-right { display: flex; gap: 20px; align-items: center; }
        nav a { color: white; text-decoration: none; }
        nav a:hover { opacity: 0.8; }
        
        .container { max-width: 900px; margin: 40px auto; padding: 0 20px; }
        
        .profile-header { background: white; padding: 40px; border-radius: 15px; box-shadow: 0 5px 20px rgba(0,0,0,0.1); margin-bottom: 30px; animation: slideIn 0.6s ease; }
        
        .profile-top { display: flex; gap: 30px; align-items: flex-start; }
        
        .avatar { width: 150px; height: 150px; border-radius: 50%; border: 5px solid #667eea; overflow: hidden; }
        .avatar img { width: 100%; height: 100%; object-fit: cover; }
        
        .profile-info h2 { font-size: 2em; margin-bottom: 5px; color: #333; }
        .profile-info p { color: #666; margin-bottom: 15px; }
        
        .profile-form { background: white; padding: 40px; border-radius: 15px; box-shadow: 0 5px 20px rgba(0,0,0,0.1); animation: slideIn 0.6s ease 0.2s both; }
        
        .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 20px; }
        .form-row.full { grid-template-columns: 1fr; }
        
        .form-group { display: flex; flex-direction: column; }
        label { font-weight: 600; margin-bottom: 8px; color: #333; }
        
        input, textarea { padding: 12px; border: 2px solid #e0e0e0; border-radius: 8px; font-size: 1em; transition: all 0.3s; }
        input:focus, textarea:focus { outline: none; border-color: #667eea; box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1); }
        
        select { padding: 12px; border: 2px solid #e0e0e0; border-radius: 8px; font-size: 1em; background: white; transition: all 0.3s; cursor: pointer; }
        select:focus { outline: none; border-color: #667eea; box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1); }
        
        textarea { resize: vertical; min-height: 100px; }
        
        .slider-group { display: flex; flex-direction: column; gap: 15px; }
        .slider-item { display: flex; align-items: center; gap: 15px; }
        .slider-item label { margin: 0; min-width: 120px; }
        .slider-item input[type="range"] { flex: 1; }
        .slider-item .value { background: #667eea; color: white; padding: 5px 10px; border-radius: 5px; min-width: 30px; text-align: center; font-weight: 600; }
        
        .button-group { display: flex; gap: 15px; margin-top: 30px; }
        button { flex: 1; padding: 12px; background: linear-gradient(135deg, #667eea, #764ba2); color: white; border: none; border-radius: 8px; font-size: 1em; font-weight: 600; cursor: pointer; transition: all 0.3s; }
        button:hover { transform: translateY(-2px); box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3); }
        
        .success { background: #e8f5e9; color: #2e7d32; padding: 12px; border-radius: 8px; margin-bottom: 20px; animation: slideIn 0.6s ease; }
        
        @keyframes slideIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
    </style>
</head>
<body>
    <nav>
        <h1>Roommate Matcher</h1>
        <div class="nav-right">
            <a href="home.jsp">Home</a>
            <a href="profile.jsp">Profile</a>
            <a href="logout">Logout</a>
        </div>
    </nav>
    
    <div class="container">
        <div class="profile-header">
            <div class="profile-top">
                <div class="avatar">
                    <img src="<%=user.getProfilePicture()%>" alt="Profile">
                </div>
                <div class="profile-info">
                    <h2><%=user.getUsername()%></h2>
                    <p><%=user.getEmail()%></p>
                    <p>Update your preferences to find better matches.</p>
                </div>
            </div>
        </div>
        
        <div class="profile-form">
            <% if (success != null) { %>
                <div class="success">✅ Profile updated successfully!</div>
            <% } %>
            
            <h3 style="margin-bottom: 20px;">Lifestyle Preferences</h3>
            
            <form method="post" action="profile-update">
                <div class="form-row">
                    <div class="form-group">
                        <label for="bio">About You</label>
                        <textarea name="bio" id="bio" placeholder="Tell others about yourself..."><%=user.getBio()%></textarea>
                    </div>
                </div>
                
                <div class="form-row full">
                    <div style="background: #f5f7fa; padding: 20px; border-radius: 10px;">
                        <h4 style="margin-bottom: 20px;">Rate yourself (0-5 scale)</h4>
                        
                        <div class="slider-item">
                            <label>Sleep Schedule</label>
                            <input type="range" name="sleep" min="0" max="5" value="<%=user.getSleep()%>" class="slider" onchange="updateValue(this)">
                            <span class="value"><%=user.getSleep()%></span>
                        </div>
                        
                        <div class="slider-item">
                            <label>Cleanliness Level</label>
                            <input type="range" name="cleanliness" min="0" max="5" value="<%=user.getCleanliness()%>" class="slider" onchange="updateValue(this)">
                            <span class="value"><%=user.getCleanliness()%></span>
                        </div>
                        
                        <div class="slider-item">
                            <label>Study Hours Per Day</label>
                            <input type="range" name="studyHours" min="0" max="5" value="<%=user.getStudyHours()%>" class="slider" onchange="updateValue(this)">
                            <span class="value"><%=user.getStudyHours()%></span>
                        </div>
                        
                        <div class="slider-item">
                            <label>Introvert Level</label>
                            <input type="range" name="introvertLevel" min="0" max="5" value="<%=user.getIntrovertLevel()%>" class="slider" onchange="updateValue(this)">
                            <span class="value"><%=user.getIntrovertLevel()%></span>
                        </div>

                        <div class="slider-item">
                            <label>Noise Tolerance</label>
                            <input type="range" name="noise" min="0" max="5" value="<%=user.getNoise()%>" class="slider" onchange="updateValue(this)">
                            <span class="value"><%=user.getNoise()%></span>
                        </div>

                        <div class="slider-item">
                            <label>Guest Frequency</label>
                            <input type="range" name="guestFrequency" min="0" max="5" value="<%=user.getGuestFrequency()%>" class="slider" onchange="updateValue(this)">
                            <span class="value"><%=user.getGuestFrequency()%></span>
                        </div>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="region">State/Region</label>
                        <select name="region" id="region">
                            <option value="Maharashtra" <%="Maharashtra".equals(user.getRegion()) ? "selected" : ""%>>Maharashtra</option>
                            <option value="Karnataka" <%="Karnataka".equals(user.getRegion()) ? "selected" : ""%>>Karnataka</option>
                            <option value="Delhi" <%="Delhi".equals(user.getRegion()) ? "selected" : ""%>>Delhi</option>
                            <option value="Tamil Nadu" <%="Tamil Nadu".equals(user.getRegion()) ? "selected" : ""%>>Tamil Nadu</option>
                            <option value="Gujarat" <%="Gujarat".equals(user.getRegion()) ? "selected" : ""%>>Gujarat</option>
                            <option value="Haryana" <%="Haryana".equals(user.getRegion()) ? "selected" : ""%>>Haryana</option>
                            <option value="Rajasthan" <%="Rajasthan".equals(user.getRegion()) ? "selected" : ""%>>Rajasthan</option>
                            <option value="Uttar Pradesh" <%="Uttar Pradesh".equals(user.getRegion()) ? "selected" : ""%>>Uttar Pradesh</option>
                            <option value="Other" <%="Other".equals(user.getRegion()) ? "selected" : ""%>>Other</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="dietType">Diet Preference</label>
                        <select name="dietType" id="dietType">
                            <option value="Vegetarian" <%="Vegetarian".equals(user.getDietType()) ? "selected" : ""%>>Vegetarian</option>
                            <option value="Non-Vegetarian" <%="Non-Vegetarian".equals(user.getDietType()) ? "selected" : ""%>>Non-Vegetarian</option>
                            <option value="Vegan" <%="Vegan".equals(user.getDietType()) ? "selected" : ""%>>Vegan</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="smoking">Smoking Status</label>
                        <select name="smoking" id="smoking">
                            <option value="0" <%=user.getSmoking() == 0 ? "selected" : ""%>>Non-Smoker</option>
                            <option value="1" <%=user.getSmoking() == 1 ? "selected" : ""%>>Smoker</option>
                        </select>
                    </div>
                </div>
                
                <div class="button-group">
                    <button type="submit">Save Changes</button>
                    <a href="home.jsp" style="flex: 1; display: flex; align-items: center; justify-content: center; background: #999; color: white; text-decoration: none; border-radius: 8px; transition: all 0.3s;">Back to Home</a>
                </div>
            </form>
        </div>
    </div>
    
    <script>
        function updateValue(el) {
            el.nextElementSibling.textContent = el.value;
        }
    </script>
</body>
</html>
