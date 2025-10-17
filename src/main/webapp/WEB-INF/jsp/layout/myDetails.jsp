<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Details</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Roboto', sans-serif;
            background: #f4f6f8;
            margin: 0;
            padding: 0;
            
            height: 100vh;
        }

        .container {
            background: #fff;
            padding: 2rem 3rem;
            border-radius: 10px;
            box-shadow: 0 6px 12px rgba(0,0,0,0.1);
            width: 400px;
            text-align: center;
        }

        h2 {
            color: #007BFF;
            margin-bottom: 1.5rem;
        }

        p {
            font-size: 1.1rem;
            color: #333;
            margin: 0.8rem 0;
        }

        .btn {
            display: inline-block;
            margin-top: 1.5rem;
            padding: 0.6rem 1.2rem;
            background: #007BFF;
            color: #fff;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
            transition: all 0.3s ease;
        }

        .btn:hover {
            background: #0056b3;
        }

        .error {
            color: #ff0000;
            margin-bottom: 1rem;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>My Details</h2>

        <!-- Display errors if any -->
        <s:if test="hasActionErrors()">
            <div class="error">
                <s:actionerror />
            </div>
        </s:if>

        <!-- Display user details -->
        <s:if test="email != null">
            <p><strong>Name:</strong> <s:property value="name"/></p>
            <p><strong>Email:</strong> <s:property value="email"/></p>
            <p><strong>Age:</strong> <s:property value="age"/></p>
        </s:if>
        
        <!-- Back button -->
        <a href="home.action" class="btn">Back to Home</a>
    </div>
</body>
</html>
