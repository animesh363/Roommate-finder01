<%@ page import="javax.servlet.http.HttpSession" %>
<%
    HttpSession sess = request.getSession();
    sess.invalidate();
    response.sendRedirect("login.jsp");
%>
