<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsf/core" prefix="f" %>
<%@ taglib uri="http://java.sun.com/jsf/html" prefix="h" %>

<f:view>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Subscription Successful</title>
  <style>
    /* fill the viewport and remove default margins */
    html, body {
      height: 100%;
      margin: 0;
    }

    /* center the card in the page */
    body {
      display: flex;
      justify-content: center;
      align-items: center;
      background-color: #e6f2f3;
      font-family: Arial, sans-serif;
    }

    /* rectangular, centered‐content card */
    .box {
      width: 600px;
      height: 300px;
      background: #ffffff;
      border-radius: 8px;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);

      /* center everything inside the card */
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      gap: 20px; /* space between message and button */
    }

    .success-message {
      font-size: 24px;
      color: #007b7f;
      text-align: center;
    }

    .button {
      background-color: #007b7f;
      color: white;
      padding: 12px 24px;
      font-size: 16px;
      border: none;
      border-radius: 5px;
      cursor: pointer;
    }

    .button:hover {
      background-color: #005c5f;
    }
  </style>
</head>
<body>
  <div class="box">
    <div class="success-message">
     Your subscription has been renewed successfully! !
    </div>

    <h:form>
      <h:commandButton
        value="Back to Plans"
        action="ExploreInsurance2"
        styleClass="button" />
    </h:form>
  </div>
</body>
</html>
</f:view>