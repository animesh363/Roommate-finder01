<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Roommate Matcher - Find Your Perfect Roommate</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f7fa;
            color: #333;
        }
        
        nav {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 15px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 100;
        }
        
        nav h1 { color: white; font-size: 1.8em; }
        
        nav .nav-right { display: flex; gap: 20px; }
        nav a { color: white; text-decoration: none; font-weight: 500; }
        nav a:hover { opacity: 0.8; }
        
        .hero {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 120px 40px;
            text-align: center;
            animation: slideInDown 0.8s ease;
        }
        
        .hero h1 { font-size: 3.5em; margin-bottom: 20px; }
        .hero p { font-size: 1.3em; margin-bottom: 30px; opacity: 0.95; }
        
        .container {
            max-width: 900px;
            margin: -50px auto 50px;
            padding: 40px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            animation: slideUp 0.8s ease 0.3s both;
        }
        
        .container h2 { text-align: center; margin-bottom: 30px; color: #333; }
        
        .auth-buttons {
            display: flex;
            gap: 15px;
            margin-bottom: 20px;
            padding-bottom: 20px;
            border-bottom: 2px solid #e0e0e0;
        }
        
        .auth-buttons a {
            flex: 1;
            padding: 10px;
            text-align: center;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 600;
            transition: all 0.3s;
        }
        
        .auth-buttons a:hover { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3); }
        
        .form-section h3 { margin-bottom: 20px; color: #555; }
        
        .students { display: flex; flex-direction: column; gap: 15px; margin-bottom: 20px; }
        
        .student-card {
            background: linear-gradient(135deg, #f5f7fa, #ffffff);
            padding: 20px;
            border-radius: 10px;
            border: 2px solid #e0e0e0;
            display: grid;
            grid-template-columns: 1fr 1fr 1fr 1fr auto;
            gap: 10px;
            align-items: end;
            transition: all 0.3s;
            animation: slideUp 0.6s ease both;
        }
        
        .student-card:hover { border-color: #667eea; box-shadow: 0 5px 15px rgba(102, 126, 234, 0.2); }
        
        .student-card input {
            padding: 10px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 0.95em;
            transition: all 0.3s;
        }
        
        .student-card input:focus { outline: none; border-color: #667eea; box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1); }
        
        .student-card .remove {
            background: #ff6b6b;
            color: white;
            border: none;
            padding: 10px 15px;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .student-card .remove:hover { background: #ff5252; }
        
        .controls {
            display: flex;
            gap: 15px;
            margin-top: 20px;
        }
        
        button {
            flex: 1;
            padding: 12px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1em;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        button:hover { transform: translateY(-2px); box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3); }
        
        button.secondary { background: linear-gradient(135deg, #ff7ab6, #ff6b9d); }
        button.secondary:hover { box-shadow: 0 10px 20px rgba(255, 107, 157, 0.3); }
        
        footer {
            background: #2c3e50;
            color: white;
            padding: 50px 40px;
            margin-top: 50px;
        }
        
        .footer-content {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 30px;
            margin-bottom: 30px;
        }
        
        .footer-section h4 { margin-bottom: 15px; font-size: 1.1em; }
        .footer-section a { display: block; color: #bdc3c7; text-decoration: none; margin-bottom: 10px; transition: all 0.3s; }
        .footer-section a:hover { color: white; padding-left: 5px; }
        
        .footer-bottom {
            max-width: 1200px;
            margin: 30px auto 0;
            padding-top: 30px;
            border-top: 1px solid #34495e;
            text-align: center;
            color: #95a5a6;
        }
        
        @keyframes slideInDown { from { opacity: 0; transform: translateY(-30px); } to { opacity: 1; transform: translateY(0); } }
        @keyframes slideUp { from { opacity: 0; transform: translateY(30px); } to { opacity: 1; transform: translateY(0); } }
        
        @media (max-width: 768px) {
            .hero h1 { font-size: 2em; }
            .student-card { grid-template-columns: 1fr; }
            .footer-content { grid-template-columns: 1fr 1fr; }
        }
    </style>
</head>
<body>
    <nav>
        <h1>Roommate Matcher</h1>
        <div class="nav-right">
            <a href="home.jsp">Home</a>
        </div>
    </nav>
    
    <div class="hero">
        <h1>Welcome to Roommate Matching System</h1>
        <p>Find your perfect roommate based on lifestyle compatibility</p>
    </div>
    
    <div class="container">
        <!-- simplified: no login/signup required for demo use -->
        
        <div class="form-section">
            <h3>Test Form (Demo)</h3>
            <p style="color: #666; margin-bottom: 15px; font-size: 0.95em;">Add students to test the matching algorithm</p>
            
            <form id="multiForm" action="match-multiple" method="post">
                <div style="margin-bottom:15px; display:flex; gap:10px; align-items:center;">
                    <label for="batchSelect" style="font-weight:600;">Add rows:</label>
                    <select id="batchSelect" name="batch" style="padding:8px; border-radius:6px;">
                        <option value="5">5 students</option>
                        <option value="10">10 students</option>
                    </select>
                    <button type="button" id="generateBtn" style="padding:8px 12px; border-radius:6px;">Generate</button>
                </div>

                <div id="students" class="students">
                    <!-- rows appended here -->
                </div>

                <div class="controls">
                    <button type="button" id="addBtn">Add Student</button>
                    <button type="button" id="clearBtn" class="secondary">Clear All</button>
                    <button type="submit">Find Matches</button>
                    <button type="button" id="saveBtn" style="background:linear-gradient(135deg,#4f46e5,#3b82f6);">Save Students</button>
                </div>
            </form>

            <!-- Saved students (server-side) -->
            <%@ page import="java.util.List" %>
            <%@ page import="com.example.Student" %>
            <%@ page import="com.example.StudentDB" %>
            <div style="margin-top:24px;">
                <h3 style="margin-bottom:10px;">Saved Students</h3>
                <div class="students">
                    <%
                        List<Student> saved = StudentDB.students;
                        for (int i = 0; i < saved.size(); i++) {
                            Student s = saved.get(i);
                    %>
                    <div class="student-card">
                        <div style="font-weight:700;"><%= s.getName() %></div>
                        <div>Sleep: <%= s.getSleepTime() %></div>
                        <div>Clean: <%= s.getCleanliness() %></div>
                        <div>Study: <%= s.getStudyHours() %></div>
                        <div style="display:flex;gap:8px;align-items:center;">
                            <form action="find-for-student" method="post" style="margin:0;">
                                <input type="hidden" name="existingIndex" value="<%= i %>" />
                                <button type="submit" style="padding:8px 12px;border-radius:6px;background:linear-gradient(135deg,#10b981,#059669);color:white;border:none;">Find roommate</button>
                            </form>
                        </div>
                    </div>
                    <% } %>
                </div>
            </div>

            <!-- Render results on home when available -->
            <div id="resultsArea" style="margin-top:24px;">
                <%@ page import="java.util.List" %>
                <%@ page import="com.example.MatchResult" %>
                <%
                    List<MatchResult> results = (List<MatchResult>) request.getAttribute("results");
                    if (results != null && !results.isEmpty()) {
                %>
                    <div style="max-width:900px;margin:0 auto;padding:16px;background:#fff;border-radius:10px;box-shadow:0 8px 24px rgba(0,0,0,0.08);">
                        <h3 style="margin-bottom:10px;">Matching Results</h3>
                        <% for (MatchResult r : results) { %>
                            <div style="display:flex;align-items:center;justify-content:space-between;padding:10px;border:1px solid #e6eef9;border-radius:8px;margin-bottom:8px;">
                                <div>
                                    <div style="font-weight:700;"><%= r.getStudentName() %></div>
                                    <div style="color:#555">Best match: <strong><%= r.getMatchName() %></strong></div>
                                </div>
                                <div style="font-weight:700;background:#2563eb;color:white;padding:6px 10px;border-radius:6px;"><%= r.getScore() %></div>
                            </div>
                        <% } %>
                    </div>
                <%
                    }
                %>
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
            <p>&copy; 2024 Roommate Matcher. Making great roommates since 2024. All rights reserved.</p>
        </div>
    </footer>
    
    <script>
        function createRow() {
            const wrap = document.createElement('div');
            wrap.className = 'student-card';
            wrap.innerHTML = `
                <div style="display:flex;flex-direction:column;">
                    <label style="font-weight:600;margin-bottom:6px;">Name</label>
                    <input type="text" name="name" placeholder="Full name" required style="min-width:200px;padding:12px;font-size:1rem;" />
                </div>
                <div style="display:flex;flex-direction:column;">
                    <label style="font-weight:600;margin-bottom:6px;">Sleep Schedule (0 = early, 5 = late)</label>
                    <input type="number" name="sleep" min="0" max="5" value="3" required style="width:100%;padding:12px;font-size:1rem;" />
                </div>
                <div style="display:flex;flex-direction:column;">
                    <label style="font-weight:600;margin-bottom:6px;">Cleanliness (0-5)</label>
                    <input type="number" name="clean" min="0" max="5" value="3" required style="width:100%;padding:12px;font-size:1rem;" />
                </div>
                <div style="display:flex;flex-direction:column;">
                    <label style="font-weight:600;margin-bottom:6px;">Study Hours (0-5)</label>
                    <input type="number" name="study" min="0" max="5" value="3" required style="width:100%;padding:12px;font-size:1rem;" />
                </div>
                <div style="display:flex;flex-direction:column;">
                    <label style="font-weight:600;margin-bottom:6px;">Introversion (0 = extrovert, 5 = introvert)</label>
                    <input type="number" name="intro" min="0" max="5" value="3" required style="width:100%;padding:12px;font-size:1rem;" />
                </div>
                <div style="display:flex;flex-direction:column;gap:8px;align-items:flex-end;">
                    <button type="button" class="remove">Remove</button>
                </div>
            `;
            wrap.querySelector('.remove').addEventListener('click', () => wrap.remove());
            return wrap;
        }

        document.getElementById('addBtn').addEventListener('click', () => document.getElementById('students').appendChild(createRow()));

        document.getElementById('clearBtn').addEventListener('click', () => {
            document.getElementById('students').innerHTML = '';
        });

        document.getElementById('students').appendChild(createRow());

        // generate N rows
        document.getElementById('generateBtn').addEventListener('click', () => {
            const n = parseInt(document.getElementById('batchSelect').value, 10) || 5;
            const list = document.getElementById('students');
            list.innerHTML = '';
            for (let i = 0; i < n; i++) list.appendChild(createRow());
        });

        // save students via POST to save-students servlet
        document.getElementById('saveBtn').addEventListener('click', () => {
            const form = document.getElementById('multiForm');
            form.action = 'save-students';
            form.submit();
        });

        document.getElementById('multiForm').addEventListener('submit', (e) => {
            const nums = document.querySelectorAll('input[type=number]');
            for (const n of nums) {
                const v = Number(n.value);
                if (isNaN(v) || v < 0 || v > 5) {
                    e.preventDefault();
                    alert('Please ensure all numeric values are between 0 and 5.');
                    return false;
                }
            }
        });
    </script>
</body>
</html>
