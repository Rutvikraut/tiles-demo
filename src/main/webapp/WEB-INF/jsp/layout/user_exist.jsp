<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>User Already Exists</title>

<style>
    body {
        font-family: "Segoe UI", Arial, sans-serif;
        background: #f4f6f8;
        margin: 0;
        height: 100vh;
        
    }
    
    .container{
    	width: 100%;
    	display:flex;
        justify-content:center;
        align-items:center;
        flex-direction:column;
    }

    .error-box {
        display:flex;
        justify-content:center;
        align-items:center;
        flex-direction:column;
        padding: 2em 3em;
        border-radius: 10px;
        text-align: center;
        width: 400px;
    }

    h2 {
        color: #c62828;
        margin-bottom: 1em;
    }

    p {
        color: #444;
        font-size: 1.1em;
    }

    .btn {
        display: inline-block;
        background: linear-gradient(135deg, #007BFF, #0056b3);
        color: white;
        padding: 0.6em 1.2em;
        text-decoration: none;
        border-radius: 6px;
        margin-top: 1.5em;
        font-weight: bold;
        transition: all 0.3s ease;
    }

    .btn:hover {
        background: linear-gradient(135deg, #339CFF, #0070e0);
        transform: translateY(-2px);
        box-shadow: 0 4px 8px rgba(0, 0, 255, 0.3);
    }
</style>
</head>

<body>

<div class="container">
	<div class="error-box">
    <h2>User Already Exists!</h2>
    <p>Please add a new user with a different email address.</p>

    <s:a href="showForm.action" cssClass="btn">Add New User</s:a>
    <s:a href="home.action" cssClass="btn">Go To Home</s:a>
</div>
</div>

</body>
</html>
