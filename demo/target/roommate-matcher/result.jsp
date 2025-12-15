<html>
<body>

<h2>Match Result</h2>

<p>Your Name: ${student.name}</p>

<c:choose>
    <c:when test="${bestMatch != null}">
        <p>Best Match: ${bestMatch.name}</p>
        <p>Compatibility Score: ${score}%</p>
    </c:when>
    <c:otherwise>
        <p>No match found yet! You are the first user.</p>
    </c:otherwise>
</c:choose>

<br><br>
<a href="index.jsp">Add Another Student</a>

</body>
</html>
