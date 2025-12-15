<%@ page import="java.util.List" %>
<%@ page import="com.example.MatchResult" %>
<%@ page import="com.example.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<MatchResult> results = (List<MatchResult>) request.getAttribute("results");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Matches - Roommate Matcher</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f5f7fa; color: #333; }
        
        nav { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 15px 40px; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 5px 15px rgba(0,0,0,0.1); position: sticky; top: 0; z-index: 100; }
        nav h1 { color: white; font-size: 1.8em; }
        nav .nav-right { display: flex; gap: 20px; align-items: center; }
        nav a { color: white; text-decoration: none; }
        nav a:hover { opacity: 0.8; }
        
        .container { max-width: 1200px; margin: 50px auto; padding: 0 20px; }
        
        .results-header { text-align: center; margin-bottom: 50px; animation: slideInDown 0.8s ease; }
        .results-header h1 { font-size: 2.5em; margin-bottom: 10px; }
        .results-header p { color: #666; font-size: 1.1em; }
        
        .matches-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(350px, 1fr)); gap: 30px; }
        
        .match-card { background: white; border-radius: 15px; overflow: hidden; box-shadow: 0 5px 20px rgba(0,0,0,0.1); transition: all 0.3s; animation: slideUp 0.6s ease both; cursor: pointer; }
        
        .match-card:nth-child(1) { animation-delay: 0.1s; }
        .match-card:nth-child(2) { animation-delay: 0.2s; }
        .match-card:nth-child(3) { animation-delay: 0.3s; }
        .match-card:nth-child(4) { animation-delay: 0.4s; }
        .match-card:nth-child(5) { animation-delay: 0.5s; }
        .match-card:nth-child(6) { animation-delay: 0.6s; }
        
        .match-card:hover { transform: translateY(-10px); box-shadow: 0 15px 40px rgba(102, 126, 234, 0.3); }
        
        .match-image { width: 100%; height: 250px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); display: flex; align-items: center; justify-content: center; }
        .match-image img { width: 180px; height: 180px; border-radius: 50%; border: 5px solid white; object-fit: cover; }
        
        .match-content { padding: 25px; }
        
        .match-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 15px; }
        .match-header h3 { font-size: 1.5em; color: #333; }
        
        .match-score { font-size: 2.5em; font-weight: 700; }
        .match-score.excellent { color: #10b981; }
        .match-score.good { color: #f59e0b; }
        .match-score.fair { color: #ef4444; }
        
        .match-percentage { font-size: 0.9em; color: #666; }
        
        .match-bio { color: #555; font-size: 0.95em; line-height: 1.5; margin-bottom: 15px; min-height: 50px; }
        
        .match-bar { background: #e0e0e0; height: 8px; border-radius: 4px; overflow: hidden; margin-bottom: 15px; }
        .match-bar-fill { height: 100%; border-radius: 4px; transition: width 0.3s ease; }
        
        .match-bar-fill.excellent { background: linear-gradient(90deg, #10b981 0%, #059669 100%); }
        .match-bar-fill.good { background: linear-gradient(90deg, #f59e0b 0%, #d97706 100%); }
        .match-bar-fill.fair { background: linear-gradient(90deg, #ef4444 0%, #dc2626 100%); }
        
        .match-action { display: flex; gap: 10px; }
        .match-action a { flex: 1; text-align: center; padding: 10px; background: linear-gradient(135deg, #667eea, #764ba2); color: white; text-decoration: none; border-radius: 8px; transition: all 0.3s; font-weight: 600; }
        .match-action a:hover { transform: translateY(-2px); }
        
        .no-matches { text-align: center; padding: 60px 20px; }
        .no-matches h2 { margin-bottom: 15px; }
        
        .back-btn { display: inline-block; margin-bottom: 30px; padding: 10px 20px; background: #667eea; color: white; text-decoration: none; border-radius: 8px; transition: all 0.3s; }
        .back-btn:hover { background: #764ba2; }
        
        @keyframes slideInDown { from { opacity: 0; transform: translateY(-30px); } to { opacity: 1; transform: translateY(0); } }
        @keyframes slideUp { from { opacity: 0; transform: translateY(30px); } to { opacity: 1; transform: translateY(0); } }
        
        @media (max-width: 768px) {
            .matches-grid { grid-template-columns: 1fr; }
            .results-header h1 { font-size: 1.8em; }
        }
    </style>
</head>
<body>
    <nav>
        <h1>🏠 Roommate Matcher</h1>
        <div class="nav-right">
            <span style="color: white;">👤 <%=user.getUsername()%></span>
            <a href="home.jsp">Home</a>
            <a href="profile.jsp">Profile</a>
            <a href="logout">Logout</a>
        </div>
    </nav>
    
    <div class="container">
        <a href="home.jsp" class="back-btn">← Find More Matches</a>
        
        <div class="results-header">
            <h1>Your Perfect Matches 💕</h1>
            <p>Sorted by compatibility percentage</p>
        </div>
        
        <% if (results == null || results.isEmpty()) { %>
            <div class="no-matches">
                <h2>No matches found</h2>
                <p>Be the first to join or update your profile!</p>
            </div>
        <% } else { %>
            <div class="matches-grid">
                <% for (MatchResult match : results) {
                    int score = match.getScore();
                    String scoreClass = score >= 80 ? "excellent" : (score >= 50 ? "good" : "fair");
                %>
                <div class="match-card">
                    <div class="match-image">
                        <img src="<%=match.getProfilePicture()%>" alt="<%=match.getMatchName()%>">
                    </div>
                    <div class="match-content">
                        <div class="match-header">
                            <h3><%=match.getMatchName()%></h3>
                            <div style="text-align: right;">
                                <div class="match-score <%=scoreClass%>"><%=score%>%</div>
                                <div class="match-percentage">Match</div>
                            </div>
                        </div>
                        
                        <div class="match-bar">
                            <div class="match-bar-fill <%=scoreClass%>" style="width: <%=score%>%;"></div>
                        </div>
                        
                        <div class="match-bio"><%=match.getBio()%></div>
                        
                        <div class="match-action">
                            <a href="#">👀 View Profile</a>
                            <a href="#">💬 Message</a>
                        </div>
                    </div>
                </div>
                <% } %>
            </div>
        <% } %>
    </div>
    
    <footer style="background: #2c3e50; color: white; padding: 30px 40px; margin-top: 50px; text-align: center;">
        <p>&copy; 2024 Roommate Matcher. Finding perfect roommates since 2024.</p>
    </footer>
</body>
</html>
