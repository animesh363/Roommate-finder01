<%@ page import="java.util.List" %>
<%@ page import="com.example.MatchResult" %>
<html>
<head>
  <meta charset="utf-8">
  <title>Matching Results</title>
  <style>
    body { font-family: Arial, sans-serif; background: linear-gradient(135deg,#a8edea,#fed6e3); color:#222; }
    .wrap { max-width:900px; margin:24px auto; padding:20px; background:white; border-radius:12px; box-shadow:0 8px 24px rgba(0,0,0,0.12); }
    h2 { text-align:center; }
    .card { display:flex; align-items:center; justify-content:space-between; gap:12px; padding:12px; border-radius:10px; margin:10px 0; }
    .score { font-weight:700; padding:8px 12px; border-radius:8px; color:white; }
    .score.high { background:linear-gradient(90deg,#00c853,#64dd17); }
    .score.mid { background:linear-gradient(90deg,#ffd600,#ff8f00); }
    .score.low { background:linear-gradient(90deg,#ff5252,#ff1744); }
  </style>
</head>
<body>
  <div class="wrap">
    <h2>Roommate Matches</h2>
    <p>Matches computed for the students you added (best match from the current pool).</p>

    <%
      List<MatchResult> results = (List<MatchResult>) request.getAttribute("results");
      if (results == null || results.isEmpty()) {
    %>
      <p>No results to show.</p>
    <%
      } else {
          for (MatchResult r : results) {
              int score = r.getScore();
              String cls = score >= 80 ? "high" : (score >= 50 ? "mid" : "low");
    %>
      <div class="card" style="background:linear-gradient(90deg,#ffffff,#f0f4ff);">
        <div>
          <div style="font-size:1.1em;font-weight:700;"><%= r.getStudentName() %></div>
          <div style="color:#555">Best match: <strong><%= r.getMatchName() %></strong></div>
        </div>
        <div class="score <%=cls%>"><%= score %></div>
      </div>
    <%
          }
      }
    %>

    <div style="text-align:center;margin-top:18px;"><a href="index.jsp">Add more students</a></div>
  </div>
</body>
</html>
