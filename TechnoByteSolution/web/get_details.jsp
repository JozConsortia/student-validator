<%-- 
    Document   : get_details
    Created on : Mar 23, 2026, 5:44:12 PM
    Author     : Administrator
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Get Details</title>
    </head>
    <body>
        <h1>Student</h1>
        <%
            String compName = pageContext.getServletContext().getInitParameter("comp_name");
            String name = (String)session.getAttribute("name");
            if(name == null) {
                response.sendRedirect("index.html");
                return;
            }
        %>
        <p>
            Hey <b><%=name%></b>, It's <b><%=compName%></b> again nice meeting you.
            <br><br>
            Please enter details of student below (Student number must be 9 digits, Predicate must be between 0 and 100):
        </p>
        <form action="GetDetailsServlet.do" method="POST">
            <table>
                <tr>
                    <td><b>Student Number</b>: </td>
                    <td><input type="text" name="studentNr" required="" pattern="\d{9}" title="Student number must be exactly 9 digits"></td>
                </tr>
                <tr>
                    <td><b>Name</b>: </td>
                    <td><input type="text" name="nameOfStudent" required=""></td>
                </tr>
                <tr>
                    <td><b>Predicate</b>: </td>
                    <td><input type="number" name="predicate" required="" min="0" max="100"/></td>
                </tr>
                <tr>
                    <td></td>
                    <td><input type="submit" value="Submit"/></td>
                </tr>
            </table>
        </form>
    </body>
</html>