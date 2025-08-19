<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsf/core" prefix="f" %>
<%@ taglib uri="http://java.sun.com/jsf/html" prefix="h" %>

<html>
<head>
    <title>Subscription List</title>
    <style>
        body {
            font-family: Arial;
            background-color: #f9f9f9;
            padding: 30px;
            margin: 0;
        }

        .center-container {
            display: flex;
            justify-content: center;
            align-items: center;
            margin-bottom: 30px;
        }

        .search-card {
            background-color: white;
            padding: 25px 30px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            width: 420px;
        }

        .search-card h2 {
            margin-top: 0;
            text-align: center;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
        }

        th, td {
            padding: 10px;
            border: 1px solid #ccc;
            text-align: left;
        }

        th {
            background-color: #e5e7eb;
        }

        .table-header {
            font-size: 1.2em;
            font-weight: bold;
        }

        .card-button {
            background-color: #2563eb;
            color: white;
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            margin-top: 10px;
            margin-right: 8px;
            cursor: pointer;
        }

        .card-button:hover {
            background-color: #1d4ed8;
        }

        .form-group {
            margin-bottom: 16px;
        }

        label {
            display: block;
            font-weight: bold;
            margin-bottom: 6px;
        }

        input[type="text"] {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }

        .button-group {
            text-align: center;
        }

        .message-container ul,
        .message-container li {
            list-style-type: none;
            margin: 0;
            padding: 0;
        }

        .pagination {
            margin-top: 20px;
            text-align: center;
        }
        .sort-icons {
            display: inline-flex;
            gap: 4px;
            margin-left: 6px;
        }
        .sort-icon {
            text-decoration: none;
            font-weight: bold;
            padding: 2px 4px;
            cursor: pointer;
            color: #fff;
            background: #4b5563;
            border-radius: 3px;
            font-size: 12px;
        }
        .sort-icon:hover {
            background: #374151;
        }
    </style>
</head>
<body>

<f:view>
    <h:form>

        <!-- Search Section -->
        <div class="center-container">
            <div class="search-card">
                <h2>Search Subscription</h2>
                <h:messages globalOnly="true" style="color:red;" layout="list" styleClass="message-container" />
                <div class="form-group">
                    <label for="searchId">Enter Subscription ID:</label>
                    <h:inputText id="searchId" value="#{subscriptionController.searchSubscriptionId}" />
                </div>
                <div class="button-group">
                    <h:commandButton value="Search" action="#{subscriptionController.searchBySubscriptionId}" styleClass="card-button" />
                    <h:commandButton value="Reset" action="#{subscriptionController.resetSearch}" styleClass="card-button" />
                    <h:commandButton value="Back" action="ExploreInsurance2" styleClass="card-button" />
                </div>
            </div>
        </div>

        <!-- Show results if search performed -->
        <h:dataTable value="#{subscriptionController.paginatedSubscriptions}" var="sub" 
                     rendered="#{subscriptionController.searchPerformed and not empty subscriptionController.subscriptionList}">

            <h:column>
                <f:facet name="header"><h:outputText value="Subscription ID" styleClass="table-header" /></f:facet>
                <h:outputText value="#{sub.subscriptionId}" />
            </h:column>

            <h:column>
                <f:facet name="header"><h:outputText value="Recipient Name" styleClass="table-header" /></f:facet>
                <h:outputText value="#{sub.recipient.firstName} #{sub.recipient.lastName}" />
            </h:column>

            <h:column>
                <f:facet name="header"><h:outputText value="Coverage ID" styleClass="table-header" /></f:facet>
                <h:outputText value="#{sub.insurancecoverageOption.coverageId}" />
            </h:column>

            <h:column>
                <f:facet name="header"><h:outputText value="Coverage Amount" styleClass="table-header" /></f:facet>
                <h:outputText value="₹#{sub.insurancecoverageOption.coverageAmount}" />
            </h:column>

            <h:column>
                <f:facet name="header"><h:outputText value="Premium" styleClass="table-header" /></f:facet>
                <h:outputText value="₹#{sub.totalPremium}" />
            </h:column>

            <h:column>
                <f:facet name="header"><h:outputText value="Paid" styleClass="table-header" /></f:facet>
                <h:outputText value="₹#{sub.amountPaid}" />
            </h:column>

            <h:column>
                <f:facet name="header"><h:outputText value="Start Date" styleClass="table-header" /></f:facet>
                <h:outputText value="#{sub.subscribeDate}" />
            </h:column>

            <h:column>
                <f:facet name="header"><h:outputText value="Expiry Date" styleClass="table-header" /></f:facet>
                <h:outputText value="#{sub.expiryDate}" />
            </h:column>

            <h:column>
                <f:facet name="header"><h:outputText value="Status" styleClass="table-header" /></f:facet>
                <h:outputText value="#{sub.status}" />
            </h:column>

            <h:column>
                <f:facet name="header"><h:outputText value="Renew" styleClass="table-header" /></f:facet>
                <h:commandButton value="Renew" action="#{subscriptionController.renewSubscription(sub.subscriptionId)}" styleClass="card-button" />
            </h:column>
        </h:dataTable>

        <!-- Pagination Controls -->
        <h:panelGroup rendered="#{subscriptionController.searchPerformed and not empty subscriptionController.subscriptionList}">
            <div class="pagination">
                <h:commandButton value="« Prev" action="#{subscriptionController.previousPage}" 
                                 disabled="#{subscriptionController.currentPage == 1}" styleClass="card-button" />

                <h:outputText value=" Page #{subscriptionController.currentPage} of #{subscriptionController.totalPages} " 
                              style="margin: 0 10px;" />

                <h:commandButton value="Next »" action="#{subscriptionController.nextPage}" 
                                 disabled="#{subscriptionController.currentPage == subscriptionController.totalPages}" styleClass="card-button" />
            </div>
        </h:panelGroup>

        <!-- Message when no subscriptions found -->
        <h:panelGroup rendered="#{subscriptionController.searchPerformed and empty subscriptionController.subscriptionList}">
            <h:outputText value="No subscriptions found." style="color: gray; font-style: italic;" />
        </h:panelGroup>

        <br/><br/>
        

    </h:form>
</f:view>

</body>
</html>