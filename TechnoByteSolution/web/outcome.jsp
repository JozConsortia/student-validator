<%-- 
    Document   : outcome
    Created on : Mar 23, 2026, 6:33:25 PM
    Author     : Administrator
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Outcome</title>
    </head>
    <body>
        <h1>Student Details</h1>
        <%
            String compName = pageContext.getServletContext().getInitParameter("comp_name");
            String studentNr = (String)request.getAttribute("studentNr");
            String name = (String) request.getAttribute("nameOfStudent");
            Integer predicate = (Integer)request.getAttribute("predicate");
            String results = "";
            
            if(predicate >= 40 && predicate <= 49){
                results = "Fail";
            }else if(predicate >= 50 && predicate <= 59){
                results = "Supplementary";
            }else if(predicate >= 60){
                results = "Pass";
            } else {
                results = "Invalid predicate mark";
            }
        %>
        <p>
            Hi it's <b><%=compName%></b> again, Below are the details of student:
        </p>
        <table border="1" style="border-collapse: collapse;">
            <tr>
                <td><b>Student Number</b>: </td>
                <td><%=studentNr%></td>
            </tr>
            <tr>
                <td><b>Name</b>: </td>
                <td><%=name%></td>
            </tr>
            <tr>
                <td><b>Predicate</b>: </td>
                <td><%=predicate%></td>
            </tr>
            <tr>
                <td><b>Outcome</b>: </td>
                <td><%=results%></td>
            </tr>
        </table>
        <p>
            Please select an option below:
        </p>
        <ul>
            <li>
                Press <a href="get_details.jsp">here</a> to enter student.
            </li>
            <li>
                Press <a href="summary.jsp">here</a> to display summary.
            </li>
            <li>
                Press <a href="EnSessionServlet.do">here</a> to end session.
            </li>
        </ul>
    </body>
</html>