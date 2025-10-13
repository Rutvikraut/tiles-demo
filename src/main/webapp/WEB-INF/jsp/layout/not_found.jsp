<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Not Found</title>

<style>
	body{
		height:100%;
		text-align:center;
		display:flex;
		flex-direction:column;
		margin:0
	}
	
	.add-btn{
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
	
	.add-btn:hover{
		background: linear-gradient(135deg, #339CFF, #0070e0);
        transform: translateY(-2px);
        box-shadow: 0 4px 8px rgba(0, 0, 255, 0.3);
	}
	
</style>
</head>
<body>
	<h2 style="color:red">Users Not Found. Please add new user</h2>
	<s:a href="showForm.action" cssClass="add-btn">  Add User </s:a>
</body>
</html>