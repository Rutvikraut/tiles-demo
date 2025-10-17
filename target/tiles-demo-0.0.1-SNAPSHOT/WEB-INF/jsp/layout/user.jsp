<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>User Details</title>

<style>
    body {
        font-family: "Segoe UI", Arial, sans-serif;
        background-color: #f4f6f8;
        margin: 0;
    }

    h2 {
        text-align: center;
        color: #004080;
        margin-bottom: 1.5em;
    }

    table {
        border-collapse: collapse;
        width: 80%;
        margin: 0 auto;
        background: #fff;
        border-radius: 8px;
        overflow: hidden;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }

    th, td {
        padding: 12px 16px;
        text-align: left;
    }

    th {
        background: #1976d2;
        color: white;
        font-weight: bold;
    }

    tr:nth-child(even) {
        background-color: #f2f8ff;
    }

    tr:hover {
        background-color: #e3f2fd;
        transition: background 0.3s ease;
    }

    /* Action Buttons */
    .action-btn {
        display: inline-block;
        background: linear-gradient(135deg, #007BFF, #0056b3);
        color: #fff;
        text-decoration: none;
        padding: 6px 12px;
        border-radius: 4px;
        font-size: 0.9em;
        margin: 0 4px;
        transition: all 0.3s ease;
    }

    .action-btn:hover {
        background: linear-gradient(135deg, #339CFF, #0070e0);
        transform: translateY(-2px);
        box-shadow: 0 2px 5px rgba(0, 0, 255, 0.2);
    }

    .action-btn.delete {
        background: linear-gradient(135deg, #e53935, #b71c1c);
    }

    .action-btn.delete:hover {
        background: linear-gradient(135deg, #ff5252, #d32f2f);
    }

    /* Footer links */
    .footer-links {
        text-align: center;
        margin-top: 2em;
    }

    .footer-links a {
        background: linear-gradient(135deg, #007BFF, #0056b3);
        color: white;
        text-decoration: none;
        padding: 8px 16px;
        margin: 0 8px;
        border-radius: 5px;
        font-weight: bold;
        transition: all 0.3s ease;
    }

    .footer-links a:hover {
        background: linear-gradient(135deg, #339CFF, #0070e0);
        transform: translateY(-2px);
    }
</style>
</head>

<body>

<h2>User Details</h2>

<table>
    <tr>
    	<th>Sr. no</th>
        <th>Name</th>
        <th>Email</th>
        <th>Age</th>
        <th>Action</th>
    </tr>
    <s:iterator value="userDetails" status="stat">
        <tr>
        	<td><s:property value="#stat.index+1" /></td>
            <td><s:property value="name" /></td>
            <td><s:property value="email" /></td>
            <td><s:property value="age" /></td>
            <td>
                <s:url var="deleteLink" action="delete">
                    <s:param name="email" value="email"/>
                </s:url>

                <s:a href="%{deleteLink}" cssClass="action-btn delete">Delete</s:a>

                <s:url var="editLink" action="edit">
                    <s:param name="email" value="email"/>
                </s:url>

                <s:a href="%{editLink}" cssClass="action-btn">Edit</s:a>
            </td>
        </tr>
    </s:iterator>
</table>

<div class="footer-links">
    <s:a href="showForm.action">Add User</s:a>
    <s:a href="home.action">Go to Home</s:a>
</div>

</body>
</html>
