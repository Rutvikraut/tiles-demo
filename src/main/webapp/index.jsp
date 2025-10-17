<%@ page language="java" session="true" %>
<%
    String userEmail = (String) session.getAttribute("userEmail");
    if (userEmail != null) {
        response.sendRedirect("home.action");
    } else {
        response.sendRedirect("showLogin.action");
    }
%>
