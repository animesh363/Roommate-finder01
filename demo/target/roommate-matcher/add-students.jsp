<%@ page import="com.example.User" %>
<%
    // Check if warden is logged in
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
    <title>Add Students - Roommate Matcher</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f5f7fa; color: #333; }
        
        nav { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 15px 40px; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 5px 15px rgba(0,0,0,0.1); position: sticky; top: 0; z-index: 100; }
        nav h1 { color: white; font-size: 1.8em; }
        nav .nav-right { display: flex; gap: 20px; align-items: center; }
        nav a { color: white; text-decoration: none; font-weight: 500; transition: all 0.3s; }
        nav a:hover { opacity: 0.8; }
        
        .container { max-width: 1000px; margin: 40px auto; padding: 0 20px; }
        
        .header { text-align: center; margin-bottom: 40px; animation: slideInDown 0.8s ease; }
        .header h1 { font-size: 2.5em; margin-bottom: 10px; color: #333; }
        .header p { color: #666; font-size: 1.1em; }
        
        .main-panel { background: white; border-radius: 15px; box-shadow: 0 5px 20px rgba(0,0,0,0.1); padding: 40px; animation: slideUp 0.8s ease 0.2s both; }
        
        .section-title { font-size: 1.5em; color: #333; margin-bottom: 25px; padding-bottom: 15px; border-bottom: 3px solid #667eea; }
        
        .students-list { display: flex; flex-direction: column; gap: 20px; margin-bottom: 30px; }
        
        .student-row {
            background: linear-gradient(135deg, #f5f7fa, #ffffff);
            padding: 20px;
            border-radius: 10px;
            border: 2px solid #e0e0e0;
            display: grid;
            grid-template-columns: 2fr 1fr 1fr 1fr 1fr auto;
            gap: 15px;
            align-items: end;
            transition: all 0.3s;
            animation: slideUp 0.6s ease both;
        }
        
        .student-row:hover { border-color: #667eea; box-shadow: 0 5px 15px rgba(102, 126, 234, 0.2); }
        
        .student-row input {
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 0.95em;
            transition: all 0.3s;
        }
        
        .student-row input:focus { outline: none; border-color: #667eea; box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1); }
        
        .student-row .remove-btn {
            background: #ff6b6b;
            color: white;
            border: none;
            padding: 12px 15px;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s;
            font-weight: 600;
        }
        
        .student-row .remove-btn:hover { background: #ff5252; transform: translateY(-2px); }
        
        .controls { display: flex; gap: 15px; margin-bottom: 30px; }
        
        button { flex: 1; padding: 14px; background: linear-gradient(135deg, #667eea, #764ba2); color: white; border: none; border-radius: 8px; font-size: 1em; font-weight: 600; cursor: pointer; transition: all 0.3s; display: flex; align-items: center; justify-content: center; gap: 10px; }
        
        button:hover { transform: translateY(-2px); box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3); }
        
        button.secondary { background: linear-gradient(135deg, #ff7ab6, #ff6b9d); }
        button.secondary:hover { box-shadow: 0 10px 20px rgba(255, 107, 157, 0.3); }
        
        button.submit { background: linear-gradient(135deg, #10b981, #059669); font-size: 1.1em; padding: 16px; }
        button.submit:hover { box-shadow: 0 10px 20px rgba(16, 185, 129, 0.3); }
        
        .info-box { background: #e3f2fd; border-left: 4px solid #667eea; padding: 15px; border-radius: 8px; margin-bottom: 20px; color: #1565c0; }
        
        .label { font-weight: 600; color: #555; margin-bottom: 5px; font-size: 0.9em; }
        
        footer { background: #2c3e50; color: white; padding: 30px 40px; margin-top: 50px; text-align: center; }
        
        @keyframes slideInDown { from { opacity: 0; transform: translateY(-30px); } to { opacity: 1; transform: translateY(0); } }
        @keyframes slideUp { from { opacity: 0; transform: translateY(30px); } to { opacity: 1; transform: translateY(0); } }
        
        @media (max-width: 768px) {
            .student-row { grid-template-columns: 1fr; }
            .header h1 { font-size: 1.8em; }
            .main-panel { padding: 20px; }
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
    
    <div class="container">
        <div class="header">
            <h1>Add Hostel Students</h1>
            <p>Register new students and find compatible roommates for shared accommodations</p>
        </div>
        
        <div class="main-panel">
            <div class="info-box">
                <strong>How it works:</strong> Fill in the details of each student below. Include their lifestyle preferences. After submission, the system will automatically find the best roommate matches.
            </div>
            
            <form id="studentForm" method="post" action="match-multiple">
                <h3 class="section-title">Student Information</h3>
                <div style="margin-bottom:15px; display:flex; gap:10px; align-items:center;">
                    <label for="batchSelect" style="font-weight:600;">Add rows:</label>
                    <select id="batchSelect" style="padding:8px; border-radius:6px;">
                        <option value="5">5 students</option>
                        <option value="10">10 students</option>
                    </select>
                    <button type="button" id="generateBtn" style="padding:8px 12px; border-radius:6px;">Generate</button>
                </div>
                <input type="hidden" name="targetIndex" id="targetIndex" value="" />
                
                <div id="studentsList" class="students-list">
                    <!-- Student rows will be added here -->
                </div>
                
                <div class="controls">
                    <button type="button" id="addBtn">Add Another Student</button>
                    <button type="button" id="clearBtn" class="secondary">Clear All</button>
                    <button type="submit" class="submit">Find Best Matches</button>
                </div>
            </form>
        </div>
    </div>
    
    <footer>
        <p>&copy; 2024 Roommate Matcher. Helping students find great roommates since 2024.</p>
    </footer>
    
    <script>
        function createStudentRow() {
            const row = document.createElement('div');
            row.className = 'student-row';
            row.style.animationDelay = (document.querySelectorAll('.student-row').length * 0.1) + 's';
            row.innerHTML = `
                <div>
                    <div class="label">Student Name</div>
                    <input type="text" name="name" placeholder="Enter student full name" required />
                </div>
                <div>
                    <div class="label">Sleep Schedule (0-5)</div>
                    <input type="number" name="sleep" min="0" max="5" value="3" required />
                </div>
                <div>
                    <div class="label">Cleanliness (0-5)</div>
                    <input type="number" name="clean" min="0" max="5" value="3" required />
                </div>
                <div>
                    <div class="label">Study Hours (0-5)</div>
                    <input type="number" name="study" min="0" max="5" value="3" required />
                </div>
                <div>
                    <div class="label">Introversion (0-5)</div>
                    <input type="number" name="intro" min="0" max="5" value="3" required />
                </div>
                <div>
                    <div class="label">Noise Tolerance (0-5)</div>
                    <input type="number" name="noise" min="0" max="5" value="3" required />
                </div>
                <div>
                    <div class="label">Diet Type</div>
                    <select name="diet" required>
                        <option value="Vegetarian">Vegetarian</option>
                        <option value="Non-Vegetarian">Non-Vegetarian</option>
                        <option value="Vegan">Vegan</option>
                    </select>
                </div>
                <div>
                    <div class="label">Smoking Status</div>
                    <select name="smoking" required>
                        <option value="0">Non-Smoker</option>
                        <option value="1">Smoker</option>
                    </select>
                </div>
                <div>
                    <div class="label">State/Region</div>
                    <select name="region" required>
                        <option value="Maharashtra">Maharashtra</option>
                        <option value="Karnataka">Karnataka</option>
                        <option value="Delhi">Delhi</option>
                        <option value="Tamil Nadu">Tamil Nadu</option>
                        <option value="Gujarat">Gujarat</option>
                        <option value="Haryana">Haryana</option>
                        <option value="Rajasthan">Rajasthan</option>
                        <option value="Uttar Pradesh">Uttar Pradesh</option>
                        <option value="Other">Other</option>
                    </select>
                </div>
                <div style="display:flex; gap:8px; align-items:center;">
                    <button type="button" class="find-btn">Find Match</button>
                    <button type="button" class="remove-btn">Remove</button>
                </div>
            `;

            row.querySelector('.remove-btn').addEventListener('click', () => row.remove());
            row.querySelector('.find-btn').addEventListener('click', () => {
                const rows = Array.from(document.querySelectorAll('.student-row'));
                const index = rows.indexOf(row);
                // set target index and submit form to find-for-student
                document.getElementById('targetIndex').value = index;
                const form = document.getElementById('studentForm');
                form.action = 'find-for-student';
                form.submit();
            });
            return row;
        }
        
        document.getElementById('addBtn').addEventListener('click', () => {
            document.getElementById('studentsList').appendChild(createStudentRow());
        });

        document.getElementById('clearBtn').addEventListener('click', () => {
            document.getElementById('studentsList').innerHTML = '';
        });

        // Generate N rows based on batch select
        document.getElementById('generateBtn').addEventListener('click', () => {
            const n = parseInt(document.getElementById('batchSelect').value, 10) || 5;
            const list = document.getElementById('studentsList');
            list.innerHTML = '';
            for (let i = 0; i < n; i++) list.appendChild(createStudentRow());
        });
        
        // Add initial student row
        document.getElementById('studentsList').appendChild(createStudentRow());
        
        // Validate form before submit
        document.getElementById('studentForm').addEventListener('submit', (e) => {
            const names = document.querySelectorAll('input[name="name"]');
            const numbers = document.querySelectorAll('input[type="number"]');
            
            if (names.length === 0) {
                e.preventDefault();
                alert('Please add at least one student!');
                return;
            }
            
            for (const name of names) {
                if (name.value.trim() === '') {
                    e.preventDefault();
                    alert('All student names are required!');
                    return;
                }
            }
            
            for (const num of numbers) {
                const val = parseInt(num.value);
                if (isNaN(val) || val < 0 || val > 5) {
                    e.preventDefault();
                    alert('All values must be between 0 and 5!');
                    return;
                }
            }
        });
    </script>
</body>
</html>
