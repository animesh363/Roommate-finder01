<%@ page import="com.example.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home - Roommate Matcher</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f5f7fa; color: #333; }
        
        nav { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 15px 40px; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 5px 15px rgba(0,0,0,0.1); position: sticky; top: 0; z-index: 100; }
        nav h1 { color: white; font-size: 1.8em; }
        nav .nav-right { display: flex; gap: 20px; align-items: center; }
        nav a { color: white; text-decoration: none; }
        nav a:hover { opacity: 0.8; }
        
        .hero { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 100px 40px; text-align: center; animation: slideInDown 0.8s ease; }
        .hero h1 { font-size: 3.5em; margin-bottom: 20px; }
        .hero p { font-size: 1.3em; margin-bottom: 30px; opacity: 0.95; }
        
        .container { max-width: 1200px; margin: 0 auto; padding: 0 20px; }
        
        .main { max-width: 600px; margin: -50px auto 50px; padding: 40px; background: white; border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.15); animation: slideUp 0.8s ease 0.3s both; }
        
        .form-section h2 { margin-bottom: 30px; color: #333; text-align: center; }
        
        .grid-inputs { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
        
        .form-group { display: flex; flex-direction: column; }
        label { font-weight: 600; margin-bottom: 8px; color: #555; font-size: 0.95em; }
        
        select { padding: 12px; border: 2px solid #e0e0e0; border-radius: 8px; font-size: 1em; cursor: pointer; transition: all 0.3s; background: white; }
        select:focus { outline: none; border-color: #667eea; box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1); }
        
        .submit-btn { background: linear-gradient(135deg, #667eea, #764ba2); color: white; border: none; padding: 14px; border-radius: 8px; font-size: 1.1em; font-weight: 600; cursor: pointer; transition: all 0.3s; margin-top: 30px; width: 100%; }
        .submit-btn:hover { transform: translateY(-2px); box-shadow: 0 10px 25px rgba(102, 126, 234, 0.3); }
        
        .features { display: grid; grid-template-columns: repeat(3, 1fr); gap: 30px; margin: 60px auto; max-width: 1200px; padding: 0 20px; margin-bottom: 100px; }
        
        .feature-card { background: white; padding: 30px; border-radius: 15px; box-shadow: 0 5px 20px rgba(0,0,0,0.1); text-align: center; transition: all 0.3s; animation: slideUp 0.8s ease 0.4s both; }
        .feature-card:hover { transform: translateY(-10px); box-shadow: 0 15px 40px rgba(102, 126, 234, 0.2); }
        
        .feature-icon { font-size: 3em; margin-bottom: 15px; }
        .feature-card h3 { margin-bottom: 10px; color: #333; }
        .feature-card p { color: #666; line-height: 1.6; }
        
        footer { background: #2c3e50; color: white; padding: 50px 40px; margin-top: 100px; }
        .footer-content { max-width: 1200px; margin: 0 auto; display: grid; grid-template-columns: repeat(4, 1fr); gap: 30px; }
        .footer-section h4 { margin-bottom: 15px; font-size: 1.1em; }
        .footer-section a { display: block; color: #bdc3c7; text-decoration: none; margin-bottom: 10px; transition: all 0.3s; }
        .footer-section a:hover { color: white; padding-left: 5px; }
        .footer-bottom { max-width: 1200px; margin: 30px auto 0; padding-top: 30px; border-top: 1px solid #34495e; text-align: center; color: #95a5a6; }
        
        @keyframes slideInDown { from { opacity: 0; transform: translateY(-30px); } to { opacity: 1; transform: translateY(0); } }
        @keyframes slideUp { from { opacity: 0; transform: translateY(30px); } to { opacity: 1; transform: translateY(0); } }
        
        @media (max-width: 768px) {
            .hero h1 { font-size: 2em; }
            .grid-inputs { grid-template-columns: 1fr; }
            .features { grid-template-columns: 1fr; }
            .footer-content { grid-template-columns: 1fr 1fr; }
        }
    </style>
</head>
<body>
    <nav>
        <h1>Roommate Matcher</h1>
        <div class="nav-right">
            <span style="color: white;"><%=user.getUsername()%></span>
            <a href="home.jsp">Home</a>
            <a href="profile.jsp">Profile</a>
            <a href="logout">Logout</a>
        </div>
    </nav>
    
    <div class="hero">
        <h1>Welcome to Roommate Matching System</h1>
        <p>Find your perfect roommate based on lifestyle compatibility</p>
    </div>
    
    <div class="main">
        <form method="post" action="find-match">
            <div class="form-section">
                <h2>Find Your Best Roommate Match</h2>
                <p style="text-align: center; color: #666; margin-bottom: 20px;">Using your current lifestyle preferences</p>
                
                <div class="grid-inputs">
                    <div class="form-group">
                        <label>Your Sleep Schedule</label>
                        <select disabled>
                            <option><%=user.getSleep()%> - <%=getSleepLabel(user.getSleep())%></option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Your Cleanliness</label>
                        <select disabled>
                            <option><%=user.getCleanliness()%> - <%=getCleanLabel(user.getCleanliness())%></option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Your Study Hours</label>
                        <select disabled>
                            <option><%=user.getStudyHours()%> - <%=getStudyLabel(user.getStudyHours())%></option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Your Introvert Level</label>
                        <select disabled>
                            <option><%=user.getIntrovertLevel()%> - <%=getIntroLabel(user.getIntrovertLevel())%></option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Your Noise Tolerance</label>
                        <select disabled>
                            <option><%=user.getNoise()%> - <%=getNoiseLabel(user.getNoise())%></option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Your Diet Type</label>
                        <select disabled>
                            <option><%=user.getDietType()%></option>
                        </select>
                    </div>
                </div>
                
                <button type="submit" class="submit-btn">Find Best Matches Now</button>
            </div>
        </form>
    </div>
    
    <div class="container">
        <div class="features">
            <div class="feature-card">
                <div class="feature-icon"></div>
                <h3>Smart Matching</h3>
                <p>Advanced algorithm analyzes 20+ factors to find your perfect match</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon"></div>
                <h3>Match Percentage</h3>
                <p>See exact compatibility scores with detailed breakdown</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon"></div>
                <h3>Real Profiles</h3>
                <p>Browse genuine profiles with photos and lifestyle details</p>
            </div>
        </div>
    </div>
    
    <footer>
        <div class="footer-content">
            <div class="footer-section">
                <h4>About</h4>
                <a href="#">About Roommate Matcher</a>
                <a href="#">How It Works</a>
                <a href="#">Success Stories</a>
            </div>
            <div class="footer-section">
                <h4>Features</h4>
                <a href="#">Smart Matching</a>
                <a href="#">Profile Settings</a>
                <a href="#">Privacy Control</a>
            </div>
            <div class="footer-section">
                <h4>Support</h4>
                <a href="#">Contact Us</a>
                <a href="#">FAQ</a>
                <a href="#">Report Issue</a>
            </div>
            <div class="footer-section">
                <h4>Legal</h4>
                <a href="#">Privacy Policy</a>
                <a href="#">Terms of Service</a>
                <a href="#">Cookie Policy</a>
            </div>
        </div>
        <div class="footer-bottom">
            <p>&copy; 2024 Roommate Matcher. Making roommates since 2024. All rights reserved.</p>
        </div>
    </footer>
    
    <%!
        String getSleepLabel(int val) {
            switch(val) {
                case 0: return "Very Late (1-2 AM)";
                case 1: return "Late (11 PM-12 AM)";
                case 2: return "Moderate (10-11 PM)";
                case 3: return "Balanced (10 PM-10 AM)";
                case 4: return "Early (8-10 PM)";
                case 5: return "Very Early (6-8 PM)";
                default: return "";
            }
        }
        String getCleanLabel(int val) {
            switch(val) {
                case 0: return "Very Messy";
                case 1: return "Messy";
                case 2: return "Average";
                case 3: return "Clean";
                case 4: return "Very Clean";
                case 5: return "Extremely Clean";
                default: return "";
            }
        }
        String getStudyLabel(int val) {
            switch(val) {
                case 0: return "Never";
                case 1: return "Rarely";
                case 2: return "Sometimes";
                case 3: return "Regularly";
                case 4: return "Often";
                case 5: return "Always";
                default: return "";
            }
        }
        String getIntroLabel(int val) {
            switch(val) {
                case 0: return "Very Extroverted";
                case 1: return "Extroverted";
                case 2: return "Ambivert";
                case 3: return "Balanced";
                case 4: return "Introverted";
                case 5: return "Very Introverted";
                default: return "";
            }
        }
        String getNoiseLabel(int val) {
            switch(val) {
                case 0: return "Very Quiet";
                case 1: return "Quiet";
                case 2: return "Moderate";
                case 3: return "Normal";
                case 4: return "Noisy";
                case 5: return "Very Noisy";
                default: return "";
            }
        }
    %>
</body>
</html>
