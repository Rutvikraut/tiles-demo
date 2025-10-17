<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Edit User Details</title>

<style>
    body {
        font-family: "Segoe UI", Arial, sans-serif;
        background: #f0f4f8;
        margin: 0;
        
    }

    .container {
        max-width: 500px;
        margin: 3em auto;
        background: #fff;
        border-radius: 10px;
        padding: 2em 3em;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    }

    h2 {
        text-align: center;
        color: #004080;
        margin-bottom: 1.5em;
    }

    label {
        display: block;
        font-weight: bold;
        color: #333;
        margin-bottom: 0.3em;
    }

    input[type="text"] {
        width: 100%;
        padding: 0.6em;
        margin-bottom: 1em;
        border: 1px solid #ccc;
        border-radius: 6px;
        box-sizing: border-box;
        transition: border-color 0.3s ease, box-shadow 0.3s ease;
    }

    input[type="text"]:focus {
        border-color: #007BFF;
        box-shadow: 0 0 5px rgba(0,123,255,0.3);
        outline: none;
    }

    .submit-btn-container {
        text-align: center;
        margin-top: 1em;
    }

    input[type="submit"], .blue-btn {
        display: inline-block;
        background: linear-gradient(135deg, #007BFF, #0056b3);
        color: white;
        padding: 0.7em 1.6em;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        font-weight: bold;
        text-decoration: none;
        transition: all 0.3s ease;
    }

    input[type="submit"]:hover, .blue-btn:hover {
        background: linear-gradient(135deg, #339CFF, #0070e0);
        transform: translateY(-2px);
        box-shadow: 0 4px 8px rgba(0, 0, 255, 0.3);
    }

    input[type="submit"]:active {
        background: #004080;
        transform: translateY(1px);
    }

    .link-container {
        text-align: center;
        margin-top: 2em;
    }

    .link-container a {
        color: #007BFF;
        text-decoration: none;
        font-weight: bold;
        margin: 0 0.5em;
    }

    .link-container a:hover {
        text-decoration: underline;
    }
</style>
</head>

<body>

<div class="container">
    <h2>Edit User Details</h2>

    <s:form action="update" method="post" theme="simple">
        <s:hidden name="originalEmail" value="%{email}"/>

        <s:textfield name="name" label="Name"/>
        <s:textfield name="email" label="Email"/>
        <s:textfield name="age" label="Age"/>

        <div class="submit-btn-container">
            <s:submit value="Update User" cssClass="blue-btn"/>
        </div>
    </s:form>

    <div class="link-container">
        <s:a href="user.action">Back to User List</s:a>
        <s:a href="home.action">Go to Home</s:a>
    </div>
</div>

</body>
</html>
