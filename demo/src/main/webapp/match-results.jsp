<%@ page import="java.util.*" %>
<%
    String warden = (String) session.getAttribute("warden");
    if (warden == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }
    
    @SuppressWarnings("unchecked")
    List<Map<String, Object>> matches = (List<Map<String, Object>>) session.getAttribute("matchResults");
    if (matches == null) matches = new ArrayList<>();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Match Results - Hostel Management</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f5f7fa; color: #333; }
        
        nav { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 15px 40px; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 5px 15px rgba(0,0,0,0.1); position: sticky; top: 0; z-index: 100; }
        nav h1 { color: white; font-size: 1.8em; }
        nav .nav-right { display: flex; gap: 20px; align-items: center; }
        nav a { color: white; text-decoration: none; font-weight: 500; transition: all 0.3s; }
        nav a:hover { opacity: 0.8; }
        
        .container { max-width: 1200px; margin: 40px auto; padding: 0 20px; }
        
        .header { text-align: center; margin-bottom: 40px; animation: slideInDown 0.8s ease; }
        .header h1 { font-size: 2.5em; margin-bottom: 10px; color: #333; }
        .header p { color: #666; font-size: 1.1em; }
        
        .results-panel { background: white; border-radius: 15px; box-shadow: 0 5px 20px rgba(0,0,0,0.1); padding: 40px; animation: slideUp 0.8s ease 0.2s both; }
        
        .match-card {
            background: linear-gradient(135deg, #f5f7fa, #ffffff);
            padding: 25px;
            border-radius: 12px;
            border-left: 5px solid #667eea;
            margin-bottom: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            transition: all 0.3s;
            animation: slideUp 0.6s ease both;
        }
        
        .match-card:hover { transform: translateX(5px); box-shadow: 0 5px 15px rgba(102, 126, 234, 0.2); }
        
        .match-info { flex: 1; }
        .match-names { font-size: 1.2em; font-weight: 600; color: #333; margin-bottom: 5px; }
        .match-note { color: #666; font-size: 0.95em; }
        
        .match-score {
            background: white;
            padding: 15px 25px;
            border-radius: 8px;
            text-align: center;
            border: 2px solid #e0e0e0;
        }
        
        .score-number { font-size: 1.8em; font-weight: 700; }
        .score-label { color: #666; font-size: 0.9em; margin-top: 5px; }
        
        .score-green { color: #10b981; border-color: #10b981; }
        .score-green .score-number { color: #10b981; }
        
        .score-orange { color: #f59e0b; border-color: #f59e0b; }
        .score-orange .score-number { color: #f59e0b; }
        
        .score-red { color: #ef4444; border-color: #ef4444; }
        .score-red .score-number { color: #ef4444; }
        
        .no-matches {
            text-align: center;
            padding: 60px 20px;
            color: #666;
        }
        
        .no-matches-icon { font-size: 4em; margin-bottom: 20px; }
        
        .action-buttons { display: flex; gap: 15px; margin-top: 30px; }
        .btn { flex: 1; padding: 14px; background: linear-gradient(135deg, #667eea, #764ba2); color: white; border: none; border-radius: 8px; font-size: 1em; font-weight: 600; cursor: pointer; transition: all 0.3s; text-decoration: none; display: flex; align-items: center; justify-content: center; }
        .btn:hover { transform: translateY(-2px); box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3); }
        .btn.secondary { background: linear-gradient(135deg, #6b7280, #4b5563); }
        
        footer { background: #2c3e50; color: white; padding: 30px 40px; margin-top: 50px; text-align: center; }
        
        @keyframes slideInDown { from { opacity: 0; transform: translateY(-30px); } to { opacity: 1; transform: translateY(0); } }
        @keyframes slideUp { from { opacity: 0; transform: translateY(30px); } to { opacity: 1; transform: translateY(0); } }
    </style>
</head>
<body>
    <nav>
        <h1>Hostel Management System</h1>
        <div class="nav-right">
            <span style="color: white;">Admin: <%=warden%></span>
            <a href="admin-dashboard.jsp">Dashboard</a>
            <a href="admin-logout">Logout</a>
        </div>
    </nav>
    
    <div class="container">
        <div class="header">
            <h1>Roommate Matches Found</h1>
            <p>Best compatibility scores for student pairs</p>
        </div>
        
        <div class="results-panel">
            <% if (matches.isEmpty()) { %>
                <div class="no-matches">
                    <div class="no-matches-icon"></div>
                    <h3>No Matches Found</h3>
                    <p>Add at least 2 students to find matches</p>
                </div>
            <% } else { %>
                <% for (Map<String, Object> match : matches) { 
                    int score = (Integer) match.get("score");
                    String scoreClass = score >= 80 ? "score-green" : (score >= 50 ? "score-orange" : "score-red");
                %>
                    <div class="match-card">
                        <div class="match-info">
                            <div class="match-names">
                                <%=match.get("student1")%> & <%=match.get("student2")%>
                            </div>
                            <div class="match-note">
                                <% if (score >= 80) { %>
                                    Excellent compatibility - Highly recommended match
                                <% } else if (score >= 50) { %>
                                    Good compatibility - Can be a good match
                                <% } else { %>
                                    Low compatibility - May need to review
                                <% } %>
                            </div>
                        </div>
                        <div class="match-score <%=scoreClass%>">
                            <div class="score-number"><%=score%>%</div>
                            <div class="score-label">Match Score</div>
                        </div>
                    </div>
                <% } %>
            <% } %>
            
            <div class="action-buttons">
                <a href="add-students.jsp" class="btn">Add More Students</a>
                <a href="admin-dashboard.jsp" class="btn secondary">Back to Dashboard</a>
            </div>
        </div>
    </div>
    
    <footer>
        <p>&copy; 2024 Hostel Management System. Helping wardens manage student accommodations.</p>
    </footer>
</body>
</html>
