<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Login</title>
    <style>
        /* Full page background */
        

        /* Login card */
        

        /* Title */
        h2 {
            margin-bottom: 30px;
            color: #004080;
            font-size: 26px;
        }

        /* Form fields */
        .form-field {
            margin-bottom: 20px;
            text-align: left;
        }

        label {
            display: block;
            font-weight: 600;
            margin-bottom: 6px;
            color: #333;
        }

        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 12px 15px;
            font-size: 14px;
            border-radius: 8px;
            border: 1px solid #ccc;
            outline: none;
            transition: all 0.3s ease;
        }

        input[type="text"]:focus, input[type="password"]:focus {
            border-color: #007BFF;
            box-shadow: 0 0 8px rgba(0,123,255,0.3);
        }

        /* Submit button */
        .btn-login {
            width: 100%;
            padding: 12px;
            font-size: 16px;
            font-weight: bold;
            border-radius: 8px;
            border: none;
            background: linear-gradient(135deg, #007BFF, #0056b3);
            color: #fff;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-login:hover {
            background: linear-gradient(135deg, #339CFF, #0070e0);
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(0,0,255,0.3);
        }

        /* Error message */
        .error-message {
            color: red;
            margin-top: 15px;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="login-container">
        <h2>User Login</h2>
        <s:form action="loginUser" method="post">
            <div class="form-field">
                <s:textfield name="email" label="Email" cssClass="input-field"/>
            </div>
            <div class="form-field">
                <s:password name="password" label="Password" cssClass="input-field"/>
            </div>
            <div class="form-field">
                <s:submit value="Login" cssClass="btn-login"/>
            </div>
        </s:form>

        <s:if test="hasActionErrors()">
            <div class="error-message">
                <s:actionerror />
            </div>
        </s:if>
    </div>
</body>
</html>
