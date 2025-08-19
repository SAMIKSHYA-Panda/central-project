<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="f" uri="http://java.sun.com/jsf/core" %>
<%@ taglib prefix="h" uri="http://java.sun.com/jsf/html" %>

<html>  
<head>  
    <title>Search Subscribed Members</title>  
    <style>  
       
        body {  
            font-family: Arial, sans-serif;  
            background-color: #f9f9f9;  
            padding: 30px;  
        }  h1 {  
        color: #2c3e50;  
        text-align: center;  
        margin-bottom: 30px;  
    }  

    .form-container {  
        display: flex;  
        justify-content: center;  
        margin-bottom: 30px;  
    }  

    .form-box {  
        background-color: white;  
        padding: 20px 30px;  
        border-radius: 8px;  
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);  
        width: 500px;  
    }  

    .global-msg {  
        display: block;  
        width: 100%;  
        text-align: center;  
        margin-bottom: 20px;  
        color: red;  
        font-size: 13px;  
    }  

    .form-group {  
        margin-bottom: 20px;  
    }  

    label {  
        display: block;  
        font-weight: bold;  
        margin-bottom: 5px;  
    }  

    input[type="text"] {  
        padding: 8px;  
        width: 100%;  
        border: 1px solid #ccc;  
        border-radius: 4px;  
    }  

    .error-msg {  
        color: red;  
        font-size: 13px;  
        margin-top: 5px;  
        display: block;  
    }  

    .or-divider {  
        text-align: center;  
        margin: 20px 0;  
        font-weight: bold;  
        color: #888;  
    }  

    .button-row {  
        margin-top: 15px;  
        display: flex;  
        justify-content: center;  
        gap: 15px;  
    }  

    .btn {  
        background-color: #2563eb;  
        color: white;  
        padding: 8px 16px;  
        border: none;  
        border-radius: 6px;  
        font-size: 14px;  
        cursor: pointer;  
    }  

    .btn:hover {  
        background-color: #1d4ed8;  
    }  

    table {  
        margin: 0 auto;  
        border-collapse: collapse;  
        width: 100%;  
        background-color: white;  
    }  

    th, td {  
        padding: 10px;  
        border: 1px solid #ccc;  
        text-align: left;  
    }  

    th {  
        background-color: #2c3e50;  
        color: white;  
        cursor: pointer;  
    }  

    h2 {  
        margin-top: 40px;  
        text-align: center;  
        color: #333;  
    }  

    .message-container ul,  
    .message-container li {  
        list-style-type: none;  
        margin: 0;  
        padding: 0;  
    }  

    .pagination-controls {  
        display: flex;  
        justify-content: center;  
        align-items: center;  
        margin-top: 20px;  
        gap: 20px;  
    }  
    .sort-icons { display: inline-flex; gap: 4px; margin-left: 6px; }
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
    /* optional style to make header links look good */  
    .sortable-header { color: inherit; text-decoration: none; font-weight: bold; }  
</style>

</head>  
<body>  
<f:view>  
    <h1>Search Subscribed Members</h1>  <div class="form-container">  
    <h:form styleClass="form-box">  
        <h:messages globalOnly="true" styleClass="global-msg message-container" layout="list" />  

        <div class="form-group">  
            <label for="subscriptionId">Subscription ID:</label>  
            <h:inputText id="subscriptionId" value="#{subscribedMemberController.subscriptionId}" />  
            <h:message for="subscriptionId" styleClass="error-msg" />  
        </div>  

        <div class="or-divider">OR</div>  

        <div class="form-group">  
            <label for="hId">Recipient HID:</label>  
            <h:inputText id="hId" value="#{subscribedMemberController.hId}" />  
            <h:message for="hId" styleClass="error-msg" />  
        </div>  

        <div class="form-group">  
            <label for="dobString">Date of Birth (yyyy-MM-dd):</label>  
            <h:inputText id="dobString" value="#{subscribedMemberController.dobString}" />  
            <h:message for="dobString" styleClass="error-msg" />  
        </div>  

        <div class="button-row">  
            <h:commandButton value="Search" action="#{subscribedMemberController.searchSubscribedMembers}" styleClass="btn" />  
<<<<<<< HEAD
            <h:commandButton value="Reset" action="#{subscribedMemberController.resetForm}" styleClass="btn" immediate="true"/>

        </div>  
    </h:form>  
</div>  

<h:panelGroup rendered="#{not empty subscribedMemberController.searchResults}">  
    <h2>Search Results</h2>  

    <h:form>  
       <h:dataTable value="#{subscribedMemberController.searchResults}" var="member" styleClass="data-table">

    <!-- Member ID -->
    <h:column>
        <f:facet name="header">
            <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                <h:outputText value="Member ID" />
                <h:panelGroup styleClass="sort-icons">
                    <h:commandLink action="#{subscribedMemberController.sortByAsc('memberId')}"
                                   rendered="#{!(subscribedMemberController.sortField eq 'memberId' and subscribedMemberController.ascending)}"
                                   styleClass="sort-icon">▲</h:commandLink>
                    <h:commandLink action="#{subscribedMemberController.sortByDesc('memberId')}"
                                   rendered="#{!(subscribedMemberController.sortField eq 'memberId' and not subscribedMemberController.ascending)}"
=======
            <h:commandButton value="Reset" type="reset" styleClass="btn" />  
        </div>  
    </h:form>  
</div>  

<h:panelGroup rendered="#{not empty subscribedMemberController.searchResults}">  
    <h2>Search Results</h2>  

    <h:form>  
       <h:dataTable value="#{subscribedMemberController.searchResults}" var="member" styleClass="data-table">

    <!-- Member ID -->
    <h:column>
        <f:facet name="header">
            <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                <h:outputText value="Member ID" />
                <h:panelGroup styleClass="sort-icons">
                    <h:commandLink action="#{subscribedMemberController.sortByAsc('memberId')}"
                                   rendered="#{!(subscribedMemberController.sortField eq 'memberId' and subscribedMemberController.ascending)}"
                                   styleClass="sort-icon">▲</h:commandLink>
                    <h:commandLink action="#{subscribedMemberController.sortByDesc('memberId')}"
                                   rendered="#{!(subscribedMemberController.sortField eq 'memberId' and not subscribedMemberController.ascending)}"
                                   styleClass="sort-icon">▼</h:commandLink>
                </h:panelGroup>
            </h:panelGroup>
        </f:facet>
        <h:outputText value="#{member.memberId}" />
    </h:column>

    <!-- Full Name -->
    <h:column>
        <f:facet name="header">
            <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                <h:outputText value="Full Name" />
                <h:panelGroup styleClass="sort-icons">
                    <h:commandLink action="#{subscribedMemberController.sortByAsc('fullName')}"
                                   rendered="#{!(subscribedMemberController.sortField eq 'fullName' and subscribedMemberController.ascending)}"
                                   styleClass="sort-icon">▲</h:commandLink>
                    <h:commandLink action="#{subscribedMemberController.sortByDesc('fullName')}"
                                   rendered="#{!(subscribedMemberController.sortField eq 'fullName' and not subscribedMemberController.ascending)}"
>>>>>>> 1774a071ac447fa447865c293a1357bef0ad6a76
                                   styleClass="sort-icon">▼</h:commandLink>
                </h:panelGroup>
            </h:panelGroup>
        </f:facet>
<<<<<<< HEAD
        <h:outputText value="#{member.memberId}" />
    </h:column>

    <!-- Full Name -->
    <h:column>
        <f:facet name="header">
            <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                <h:outputText value="Full Name" />
                <h:panelGroup styleClass="sort-icons">
                    <h:commandLink action="#{subscribedMemberController.sortByAsc('fullName')}"
                                   rendered="#{!(subscribedMemberController.sortField eq 'fullName' and subscribedMemberController.ascending)}"
                                   styleClass="sort-icon">▲</h:commandLink>
                    <h:commandLink action="#{subscribedMemberController.sortByDesc('fullName')}"
                                   rendered="#{!(subscribedMemberController.sortField eq 'fullName' and not subscribedMemberController.ascending)}"
=======
        <h:outputText value="#{member.fullName}" />
    </h:column>

    <!-- Date of Birth -->
    <h:column>
        <f:facet name="header">
            <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                <h:outputText value="Date of Birth" />
                <h:panelGroup styleClass="sort-icons">
                    <h:commandLink action="#{subscribedMemberController.sortByAsc('dob')}"
                                   rendered="#{!(subscribedMemberController.sortField eq 'dob' and subscribedMemberController.ascending)}"
                                   styleClass="sort-icon">▲</h:commandLink>
                    <h:commandLink action="#{subscribedMemberController.sortByDesc('dob')}"
                                   rendered="#{!(subscribedMemberController.sortField eq 'dob' and not subscribedMemberController.ascending)}"
>>>>>>> 1774a071ac447fa447865c293a1357bef0ad6a76
                                   styleClass="sort-icon">▼</h:commandLink>
                </h:panelGroup>
            </h:panelGroup>
        </f:facet>
<<<<<<< HEAD
        <h:outputText value="#{member.fullName}" />
    </h:column>

    <!-- Date of Birth -->
    <h:column>
        <f:facet name="header">
            <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                <h:outputText value="Date of Birth" />
                <h:panelGroup styleClass="sort-icons">
                    <h:commandLink action="#{subscribedMemberController.sortByAsc('dob')}"
                                   rendered="#{!(subscribedMemberController.sortField eq 'dob' and subscribedMemberController.ascending)}"
                                   styleClass="sort-icon">▲</h:commandLink>
                    <h:commandLink action="#{subscribedMemberController.sortByDesc('dob')}"
                                   rendered="#{!(subscribedMemberController.sortField eq 'dob' and not subscribedMemberController.ascending)}"
=======
        <h:outputText value="#{member.dob}">
            <f:convertDateTime pattern="dd-MM-yyyy" />
        </h:outputText>
    </h:column>

    <!-- Gender -->
    <h:column>
        <f:facet name="header">
            <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                <h:outputText value="Gender" />
                <h:panelGroup styleClass="sort-icons">
                    <h:commandLink action="#{subscribedMemberController.sortByAsc('gender')}"
                                   rendered="#{!(subscribedMemberController.sortField eq 'gender' and subscribedMemberController.ascending)}"
                                   styleClass="sort-icon">▲</h:commandLink>
                    <h:commandLink action="#{subscribedMemberController.sortByDesc('gender')}"
                                   rendered="#{!(subscribedMemberController.sortField eq 'gender' and not subscribedMemberController.ascending)}"
>>>>>>> 1774a071ac447fa447865c293a1357bef0ad6a76
                                   styleClass="sort-icon">▼</h:commandLink>
                </h:panelGroup>
            </h:panelGroup>
        </f:facet>
<<<<<<< HEAD
        <h:outputText value="#{member.dob}">
            <f:convertDateTime pattern="dd-MM-yyyy" />
        </h:outputText>
    </h:column>

    <!-- Gender -->
    <h:column>
        <f:facet name="header">
            <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                <h:outputText value="Gender" />
                <h:panelGroup styleClass="sort-icons">
                    <h:commandLink action="#{subscribedMemberController.sortByAsc('gender')}"
                                   rendered="#{!(subscribedMemberController.sortField eq 'gender' and subscribedMemberController.ascending)}"
                                   styleClass="sort-icon">▲</h:commandLink>
                    <h:commandLink action="#{subscribedMemberController.sortByDesc('gender')}"
                                   rendered="#{!(subscribedMemberController.sortField eq 'gender' and not subscribedMemberController.ascending)}"
=======
        <h:outputText value="#{member.gender}" />
    </h:column>

    <!-- Relation with Proposer -->
    <h:column>
        <f:facet name="header">
            <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                <h:outputText value="Relation with Proposer" />
                <h:panelGroup styleClass="sort-icons">
                    <h:commandLink action="#{subscribedMemberController.sortByAsc('relationWithProposer')}"
                                   rendered="#{!(subscribedMemberController.sortField eq 'relationWithProposer' and subscribedMemberController.ascending)}"
                                   styleClass="sort-icon">▲</h:commandLink>
                    <h:commandLink action="#{subscribedMemberController.sortByDesc('relationWithProposer')}"
                                   rendered="#{!(subscribedMemberController.sortField eq 'relationWithProposer' and not subscribedMemberController.ascending)}"
>>>>>>> 1774a071ac447fa447865c293a1357bef0ad6a76
                                   styleClass="sort-icon">▼</h:commandLink>
                </h:panelGroup>
            </h:panelGroup>
        </f:facet>
<<<<<<< HEAD
        <h:outputText value="#{member.gender}" />
    </h:column>

    <!-- Relation with Proposer -->
    <h:column>
        <f:facet name="header">
            <h:panelGroup layout="block" style="display: flex; align-items: center; justify-content: center;">
                <h:outputText value="Relation with Proposer" />
                <h:panelGroup styleClass="sort-icons">
                    <h:commandLink action="#{subscribedMemberController.sortByAsc('relationWithProposer')}"
                                   rendered="#{!(subscribedMemberController.sortField eq 'relationWithProposer' and subscribedMemberController.ascending)}"
                                   styleClass="sort-icon">▲</h:commandLink>
                    <h:commandLink action="#{subscribedMemberController.sortByDesc('relationWithProposer')}"
                                   rendered="#{!(subscribedMemberController.sortField eq 'relationWithProposer' and not subscribedMemberController.ascending)}"
                                   styleClass="sort-icon">▼</h:commandLink>
                </h:panelGroup>
            </h:panelGroup>
        </f:facet>
        <h:outputText value="#{member.relationWithProposer}" />
    </h:column>

</h:dataTable>

        <!-- Pagination Controls -->  
        <div class="pagination-controls">  
            <h:commandButton value="Previous" action="#{subscribedMemberController.prevPage}"  
                             disabled="#{subscribedMemberController.currentPage == 0}" styleClass="btn" />  

=======
        <h:outputText value="#{member.relationWithProposer}" />
    </h:column>

</h:dataTable>

        <!-- Pagination Controls -->  
        <div class="pagination-controls">  
            <h:commandButton value="Previous" action="#{subscribedMemberController.prevPage}"  
                             disabled="#{subscribedMemberController.currentPage == 0}" styleClass="btn" />  

>>>>>>> 1774a071ac447fa447865c293a1357bef0ad6a76
            <h:outputText value="Page #{subscribedMemberController.currentPage + 1} of #{subscribedMemberController.totalPages}" />  

            <h:commandButton value="Next" action="#{subscribedMemberController.nextPage}"  
                             disabled="#{(subscribedMemberController.currentPage + 1) * subscribedMemberController.pageSize >= subscribedMemberController.totalResults}"  
                             styleClass="btn" />  
        </div>  
    </h:form>  
</h:panelGroup> 

</f:view>

</body>  
</html>