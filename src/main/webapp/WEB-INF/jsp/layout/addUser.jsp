<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta http-equiv="refresh" content="600;url=showLogin.action">
<title>Add New User</title>

<style>
    body {
        font-family: "Segoe UI", Arial, sans-serif;
        background: #f0f4f8;
        margin: 0;
        
    }

    h2 {
        color: #004080;
        text-align: center;
        margin-bottom: 1em;
    }
    
    .container {
            max-width: 500px;
            margin: 2em auto;
            padding: 2em;
            display:flex;
            flex-direction:column;
            align-items:center;
            justify-content:center;
            border-radius: 10px;
            background:#fff;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
    

    label {
        font-weight: bold;
        color: #333;
        margin-right:2rem
    }
    

    input[type="text"],input[type="number"],input[type="password"] {
        width: 100%;
        padding: 0.6em;
        margin-top: 0.3em;
        margin-bottom: 1em;
        border: 1px solid #ccc;
        border-radius: 5px;
        box-sizing: border-box;
        transition: border-color 0.3s ease;
    }

    input[type="text"]:focus {
        border-color: #007BFF;
        outline: none;
        box-shadow: 0 0 5px rgba(0,123,255,0.3);
    }

    input[type="submit"], .blue-btn {
        display: inline-block;
        background: linear-gradient(135deg, #007BFF, #0056b3);
        color: white;
        padding: 0.7em 1.4em;
        text-decoration: none;
        font-weight: bold;
        border-radius: 6px;
        border: none;
        cursor: pointer;
        transition: all 0.3s ease;
    }
    
    .submit-btn{
    	width: 100%;
    	margin-top:2rem;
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
        margin-top: 1.5em;
        text-align: center;
    }

    .link-container a {
        display: inline-block;
        margin: 0.5em;
        color: #fff;
        text-decoration: none;
        font-weight: bold;
    }

    .error-message {
            color: red;
            margin-top: 15px;
            font-weight: bold;
        }
        
</style>
</head>

<body>

<div class="container">
    <h2>Add New User</h2>

    <s:form action="addUser" method="post">
        <s:textfield name="name" label="Name" required="true"/>
        <s:textfield name="email" label="Email" required="true"/>
        <s:textfield name="age" label="Age" value="" required="true">
	        <s:param name="type">number</s:param>
	    </s:textfield>
        <s:textfield name="password" label="Password" value="" required="true">
        	<s:param name="type">password</s:param>
        </s:textfield>
        <s:submit value="Add User" cssClass="blue-btn submit-btn"/>
    <s:if test="hasActionErrors()">
            <div class="error-message">
                <s:actionerror />
            </div>
        </s:if>
    </s:form>

    <div class="link-container">
        <s:a href="user.action" cssClass="blue-btn">Get User Details</s:a>
        <s:a href="home.action" cssClass="blue-btn">Go to Home</s:a>
    </div>
</div>


</body>
</html>
