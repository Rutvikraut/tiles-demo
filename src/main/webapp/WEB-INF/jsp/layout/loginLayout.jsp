<%@ taglib prefix="tiles" uri="http://tiles.apache.org/tags-tiles" %>
<%@ taglib prefix="s" uri="/struts-tags" %>
<html>
<head>
    <title>Login Page</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f4f4;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
            margin: 0;
        }
        .login-container {
            background: white;
            display:flex;
            flex-direction:column;
            justify-content:center;
            align-items:center;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
            border-radius: 12px;
            width: 320px;
            padding: 20px;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        
    </style>
</head>
<body>
    <div class="login-container">
        <tiles:insertAttribute name="body"/>
    </div>
</body>
</html>
