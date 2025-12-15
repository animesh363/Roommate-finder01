<%@ page import="com.example.User" %>
<%@ page import="com.example.UserDB" %>
<%
    User user = (User) session.getAttribute("user");
    String error = (String) request.getAttribute("error");
    String isRegister = request.getParameter("register");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%=isRegister != null ? "Register" : "Login"%> - Roommate Matcher</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .container { display: grid; grid-template-columns: 1fr 1fr; gap: 0; width: 90%; max-width: 900px; background: white; border-radius: 20px; box-shadow: 0 20px 60px rgba(0,0,0,0.3); overflow: hidden; animation: slideIn 0.6s ease; }
        
        .left { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 60px 40px; display: flex; flex-direction: column; justify-content: center; }
        
        .left h1 { font-size: 2.5em; margin-bottom: 20px; animation: fadeInDown 0.8s ease; }
        
        .left p { font-size: 1.1em; line-height: 1.6; margin-bottom: 30px; opacity: 0.9; animation: fadeInUp 0.8s ease; }
        
        .right { padding: 60px 40px; }
        
        .right h2 { font-size: 2em; margin-bottom: 10px; color: #333; animation: fadeInDown 0.8s ease 0.2s both; }
        
        .toggle-text { font-size: 0.9em; color: #666; margin-bottom: 30px; animation: fadeInUp 0.8s ease 0.3s both; }
        
        .toggle-text a { color: #667eea; text-decoration: none; font-weight: 600; cursor: pointer; }
        
        .form-group { margin-bottom: 20px; animation: fadeInUp 0.8s ease 0.4s both; }
        
        label { display: block; margin-bottom: 8px; color: #333; font-weight: 500; }
        
        input { width: 100%; padding: 12px; border: 2px solid #e0e0e0; border-radius: 8px; font-size: 1em; transition: all 0.3s; }
        
        input:focus { outline: none; border-color: #667eea; box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1); }
        
        button { width: 100%; padding: 12px; background: linear-gradient(135deg, #667eea, #764ba2); color: white; border: none; border-radius: 8px; font-size: 1em; font-weight: 600; cursor: pointer; transition: all 0.3s; margin-top: 20px; animation: fadeInUp 0.8s ease 0.5s both; }
        
        button:hover { transform: translateY(-2px); box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3); }
        
        .error { background: #ffebee; color: #b00020; padding: 12px; border-radius: 8px; margin-bottom: 20px; animation: shake 0.5s; }
        
        @keyframes slideIn { from { opacity: 0; transform: translateY(30px); } to { opacity: 1; transform: translateY(0); } }
        @keyframes fadeInDown { from { opacity: 0; transform: translateY(-20px); } to { opacity: 1; transform: translateY(0); } }
        @keyframes fadeInUp { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
        @keyframes shake { 0%, 100% { transform: translateX(0); } 25% { transform: translateX(-10px); } 75% { transform: translateX(10px); } }
        
        @media (max-width: 768px) {
            .container { grid-template-columns: 1fr; }
            .left { padding: 40px 30px; }
            .left h1 { font-size: 1.8em; }
            .right { padding: 40px 30px; }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="left">
            <h1>🏠 Roommate<br>Matcher</h1>
            <p>Find your perfect roommate match based on lifestyle compatibility. Connect with people who share your habits and preferences!</p>
        </div>
        
        <div class="right">
            <h2 id="formTitle"><%=isRegister != null ? "Create Account" : "Welcome Back"%></h2>
            <div class="toggle-text">
                <span id="toggleText"><%=isRegister != null ? "Already have an account?" : "New user?"%></span>
                <a onclick="toggleForm()"><%=isRegister != null ? "Login" : "Sign Up"%></a>
            </div>
            
            <% if (error != null) { %>
                <div class="error"><%=error%></div>
            <% } %>
            
            <form id="authForm" method="post" action="login">
                <div id="emailGroup" class="form-group" style="display:<%=isRegister != null ? "block" : "none"%>;">
                    <label>Email Address</label>
                    <input type="email" name="email" placeholder="you@example.com">
                </div>
                
                <div class="form-group">
                    <label>Username</label>
                    <input type="text" name="username" placeholder="Choose a username" required>
                </div>
                
                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" placeholder="Enter your password" required>
                </div>
                
                <input type="hidden" name="action" id="actionInput" value="<%=isRegister != null ? "register" : "login"%>">
                
                <button type="submit" id="submitBtn"><%=isRegister != null ? "Create Account" : "Login"%></button>
            </form>
        </div>
    </div>
    
    <script>
        function toggleForm() {
            const isReg = document.getElementById("emailGroup").style.display === "none";
            const form = document.getElementById("authForm");
            
            document.getElementById("formTitle").textContent = isReg ? "Create Account" : "Welcome Back";
            document.getElementById("toggleText").textContent = isReg ? "Already have an account?" : "New user?";
            document.getElementById("submitBtn").textContent = isReg ? "Create Account" : "Login";
            document.getElementById("actionInput").value = isReg ? "register" : "login";
            document.getElementById("emailGroup").style.display = isReg ? "block" : "none";
            
            window.location.href = isReg ? "login.jsp?register=1" : "login.jsp";
        }
    </script>
</body>
</html>
