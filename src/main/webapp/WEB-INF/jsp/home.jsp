<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Home - Struts 6.4 + Tiles Example</title>

<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script>
    $(document).ready(function() {
        console.log("jQuery loaded successfully!");

        // Print role from session in browser console
        var role = "${sessionScope.role}";
        console.log("Current Role:", role);

        // Optional: check if role is empty or undefined
        if (!role) {
            console.warn("No role found in session!");
        }
    });
</script>


<style>
    body {
        font-family: "Segoe UI", Arial, sans-serif;
        background: #f0f4f8;
        margin: 0;
        padding: 0;
        height: 100vh;
        text-align: center;
    }

    h3 {
        color: #004080;
        font-size: 1.8em;
        margin-bottom: 0.5em;
    }

    p {
        font-size: 1.1em;
        color: #555;
        margin-bottom: 2em;
    }

    .btn {
        display: inline-block;
        background: linear-gradient(135deg, #007BFF, #0056b3);
        color: white;
        text-decoration: none;
        padding: 0.8em 1.6em;
        margin: 0.5em;
        border-radius: 6px;
        font-weight: bold;
        transition: all 0.3s ease;
        box-shadow: 0 4px 6px rgba(0,0,0,0.1);
    }

    .btn:hover {
        background: linear-gradient(135deg, #339CFF, #0070e0);
        transform: translateY(-2px);
        box-shadow: 0 6px 10px rgba(0,0,255,0.2);
    }

    .btn:active {
        background: #004080;
        transform: translateY(1px);
    }
</style>
</head>

<body>
    <h3>Welcome to the Struts 6.4 application!</h3>
    <c:if test="${sessionScope.role == 'ADMIN'}">
    	<p>This is the admin page content.</p>
    </c:if>
    <c:if test="${sessionScope.role == 'USER'}">
    	<p>This is the user page content.</p>
    </c:if>
    <%--
    <a href="user.action" class="btn">Get User Details</a>
    <a href="showForm.action" class="btn">Add User</a>
     --%>
    
    <c:if test="${sessionScope.role == 'ADMIN'}">
        <a href="user.action" class="btn">Get User Details</a>
        <a href="showForm.action" class="btn">Add User</a>
    </c:if>
    <a href="myDetails.action" class="btn">My Details</a>
</body>
</html>
