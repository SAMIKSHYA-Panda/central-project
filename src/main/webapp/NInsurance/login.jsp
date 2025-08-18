<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="f" uri="http://java.sun.com/jsf/core" %>
<%@ taglib prefix="h" uri="http://java.sun.com/jsf/html" %>

<html>
<head>
    <title>Login</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #eef2f7; 
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh; /* Full viewport height */
            margin: 0;
        }

        .login-container {
            background-color: #fff;
            padding: 30px 40px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            width: 350px;
            text-align: center;
        }

        h2 {
            margin-bottom: 20px;
            color: #333;
        }

        label {
            font-weight: bold;
            display: inline-block;
            margin-bottom: 5px;
            color: #444;
        }

        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 8px 10px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }

        input[type="submit"], .login-button {
            background-color: #4CAF50;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            width: 100%;
            font-size: 14px;
        }

        input[type="submit"]:hover, .login-button:hover {
            background-color: #45a049;
        }

        /* Remove red dot from JSF validation messages */
        .no-bullet {
            list-style-type: none;
            padding: 0;
            margin: 10px 0 0 0;
            color: red;
        }

        .no-bullet li {
            list-style-type: none !important;
            background: none !important;
            padding-left: 0 !important;
        }
    </style>
</head>
<body>
<f:view>
    <div class="login-container">
        <h:form>
            <h2>Login</h2>
            
            <h:outputLabel for="username" value="Username:" /><br/>
            <h:inputText id="username" value="#{loginController.username}" required="true" /><br/><br/>
            
            <h:outputLabel for="password" value="Password:" /><br/>
            <h:inputSecret id="password" value="#{loginController.password}" required="true" /><br/><br/>
            
            <h:commandButton value="Login" action="#{loginController.login}" styleClass="login-button" />
            
            <h:messages globalOnly="true" styleClass="no-bullet" />
        </h:form>
    </div>
</f:view>
</body>
</html>