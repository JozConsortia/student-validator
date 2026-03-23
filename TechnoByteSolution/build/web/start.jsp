<%-- 
    Document   : start
    Created on : Mar 23, 2026, 5:13:28 PM
    Author     : Administrator
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Start Page</title>
    </head>
    <body>
        <h1>Start</h1>
        <%
            String compName = pageContext.getServletContext().getInitParameter("comp_name");
        %>
        <p>
            Hey My name is <%=compName%>, What is your name?
        </p>
        <form action="StartServlet.do" method="POST">
            <table>
                <tr>
                    <td><b>Name</b>: </td>
                    <td><input name="name" type="text" required=""/></td>
                </tr>
                <tr>
                    <td></td>
                    <td><input type="submit" value="Submit"/></td>
                </tr>
            </table>
        </form>
    </body>
</html>