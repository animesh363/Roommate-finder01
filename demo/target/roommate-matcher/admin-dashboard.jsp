<%@ page import="java.util.*" %>
<%
    String warden = (String) session.getAttribute("warden");
    if (warden == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Warden Dashboard - Hostel Management</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f5f7fa; color: #333; }
        
        nav { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 15px 40px; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 5px 15px rgba(0,0,0,0.1); position: sticky; top: 0; z-index: 100; }
        nav h1 { color: white; font-size: 1.8em; }
        nav .nav-right { display: flex; gap: 20px; align-items: center; }
        nav a { color: white; text-decoration: none; font-weight: 500; transition: all 0.3s; }
        nav a:hover { opacity: 0.8; }
        
        .hero { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 80px 40px; text-align: center; }
        .hero h1 { font-size: 3em; margin-bottom: 15px; }
        .hero p { font-size: 1.2em; margin-bottom: 30px; opacity: 0.95; }
        
        .container { max-width: 1200px; margin: 0 auto; padding: 0 20px; }
        
        .dashboard { margin: 50px auto; display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 30px; padding: 0 20px; animation: slideUp 0.6s ease; }
        
        .card { background: white; padding: 40px; border-radius: 15px; box-shadow: 0 5px 20px rgba(0,0,0,0.1); text-align: center; transition: all 0.3s; }
        .card:hover { transform: translateY(-10px); box-shadow: 0 15px 40px rgba(102, 126, 234, 0.2); }
        
        .card-icon { font-size: 3.5em; margin-bottom: 15px; }
        .card h3 { margin-bottom: 12px; color: #333; font-size: 1.4em; }
        .card p { color: #666; margin-bottom: 20px; line-height: 1.6; }
        
        .btn { display: inline-block; padding: 12px 30px; background: linear-gradient(135deg, #667eea, #764ba2); color: white; text-decoration: none; border-radius: 8px; font-weight: 600; transition: all 0.3s; border: none; cursor: pointer; font-size: 1em; }
        .btn:hover { transform: translateY(-2px); box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3); }
        
        .stats { display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; margin: 50px auto; max-width: 1200px; padding: 0 20px; }
        .stat-card { background: white; padding: 30px; border-radius: 15px; box-shadow: 0 5px 20px rgba(0,0,0,0.1); text-align: center; }
        .stat-number { font-size: 2.5em; color: #667eea; font-weight: 700; }
        .stat-label { color: #666; margin-top: 10px; }
        
        footer { background: #2c3e50; color: white; padding: 30px 40px; margin-top: 100px; text-align: center; }
        
        @keyframes slideUp { from { opacity: 0; transform: translateY(30px); } to { opacity: 1; transform: translateY(0); } }
        
        @media (max-width: 768px) {
            .hero h1 { font-size: 2em; }
            .stats { grid-template-columns: 1fr; }
        }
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
    
    <div class="hero">
        <h1>Welcome, Admin!</h1>
        <p>Manage your hostel students and find the best roommate matches</p>
    </div>
    
    <div class="container">
        <div class="stats">
            <div class="stat-card">
                <div class="stat-number">0</div>
                <div class="stat-label">Students Registered</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">0</div>
                <div class="stat-label">Matches Found</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">0</div>
                <div class="stat-label">Room Allocations</div>
            </div>
        </div>
    </div>
    
    <div class="dashboard">
        <div class="card">
            <div class="card-icon"></div>
            <h3>Add New Students</h3>
            <p>Register new students in the hostel and collect their lifestyle preferences</p>
            <a href="add-students.jsp" class="btn"> Add Students</a>
        </div>
        
        <div class="card">
            <div class="card-icon"></div>
            <h3>View All Students</h3>
            <p>See all registered students and their profile information</p>
            <a href="students-list.jsp" class="btn"> View Students</a>
        </div>
        
        <div class="card">
            <div class="card-icon"></div>
            <h3>Find Matches</h3>
            <p>Get AI-powered roommate matching recommendations</p>
            <a href="add-students.jsp" class="btn"> Find Matches</a>
        </div>
        
        <div class="card">
            <div class="card-icon"></div>
            <h3>Room Allocation</h3>
            <p>Allocate matched students to hostel rooms</p>
            <a href="room-allocation.jsp" class="btn"> Allocate Rooms</a>
        </div>
        
        <div class="card">
            <div class="card-icon"></div>
            <h3>Reports</h3>
            <p>View detailed reports and analytics</p>
            <a href="reports.jsp" class="btn"> Reports</a>
        </div>
        
        <div class="card">
            <div class="card-icon"></div>
            <h3>Settings</h3>
            <p>Configure hostel preferences and matching parameters</p>
            <a href="settings.jsp" class="btn"> Settings</a>
        </div>
    </div>
    
    <footer>
        <p>&copy; 2024 Hostel Management System. Helping wardens manage student accommodations.</p>
    </footer>
</body>
</html>
