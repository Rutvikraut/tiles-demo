<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>My Struts Tiles Example</title>
    <style>
        /* --- Header Styles --- */
        .header {
            background: linear-gradient(135deg, #1976d2, #0d47a1);
            color: white;
            padding: 1em 2em;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.2);
        }

        .header h2 {
            margin: 0;
            font-family: "Segoe UI", Arial, sans-serif;
            color:#fff;
            font-weight: 500;
        }

        .nav-links a {
            color: white;
            text-decoration: none;
            margin-left: 20px;
            font-weight: bold;
            transition: color 0.3s ease;
        }

        .nav-links a:hover {
            color: #bbdefb;
        }
    </style>
</head>
<body>
    <div class="header">
        <h2>My Application Header</h2>

        <div class="nav-links">
            <a href="home.action">Home</a>
            <a href="user.action">Users</a>
            
            <a href="logOut.action">LogOut</a>
        </div>
    </div>
</body>
</html>
