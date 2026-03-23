<%-- 
    Document   : error
    Created on : Mar 23, 2026
    Author     : Administrator
--%>

<%@page isErrorPage="true" contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Error</title>
    </head>
    <body>
        <h1>Error Occurred</h1>
        <%
            String compName = pageContext.getServletContext().getInitParameter("comp_name");
            String errorMessage = (String)request.getAttribute("errorMessage");
            if(errorMessage == null) {
                errorMessage = "An unexpected error occurred.";
            }
        %>
        <p>
            <b><%=compName%></b> says: <%=errorMessage%>
        </p>
        <p>
            Please <a href="get_details.jsp">try again</a> or <a href="EnSessionServlet.do">end session</a>.
        </p>
    </body>
</html>