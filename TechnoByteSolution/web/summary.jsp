<%-- 
    Document   : summary
    Created on : Mar 23, 2026, 6:52:19 PM
    Author     : Administrator
--%>

<%@page import="java.util.List"%>
<%@page import="za.ac.tut.model.bl.StudentObject"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Summary</title>
    </head>
    <body>
        <h1>Summary</h1>
        <%
            String compName = pageContext.getServletContext().getInitParameter("comp_name");
            String name = (String)session.getAttribute("name");
            Integer totalNumberOfStudent = (Integer)session.getAttribute("totalNumberOfStudent");
            Integer totalNumberOfStudentFailed = (Integer)session.getAttribute("totalNumberOfStudentFailed");
            Integer totalNumberSupp = (Integer)session.getAttribute("totalNumberSupp");
            Integer totalNumberOfStudentPassed = (Integer)session.getAttribute("totalNumberOfStudentPassed");
            List<StudentObject> studentsFailed = (List<StudentObject>)session.getAttribute("studentsFailed");
            List<StudentObject> studentsSupp = (List<StudentObject>)session.getAttribute("studentsSupp");
            List<StudentObject> studentsPassed = (List<StudentObject>)session.getAttribute("studentsPassed");
            
            // Handle null values
            if(totalNumberOfStudent == null) totalNumberOfStudent = 0;
            if(totalNumberOfStudentFailed == null) totalNumberOfStudentFailed = 0;
            if(totalNumberSupp == null) totalNumberSupp = 0;
            if(totalNumberOfStudentPassed == null) totalNumberOfStudentPassed = 0;
        %>
        <p>
            Hey <b><%=name%></b>, it's <b><%=compName%></b> again. Here is the summary of student entered.
        </p>
        <table border="1" style="border-collapse: collapse;">
            <tr>
                <td><b>Number of Student</b>:</td>
                <td><%=totalNumberOfStudent%></td>
            </tr>
            <tr>
                <td><b>Total Number of Student Passed</b>:</td>
                <td><%=totalNumberOfStudentPassed%></td>
            </tr>
            <tr>
                <td><b>Total Number of Student Failed</b>:</td>
                <td><%=totalNumberOfStudentFailed%></td>
            </tr>
            <tr>
                <td><b>Total Number of Student Supplementary</b>:</td>
                <td><%=totalNumberSupp%></td>
            </tr>
        </table>
        
        <br><br>
        
        <%-- Passed Students --%>
        <p>All student <b>Passes</b> displayed below:</p>
        <table border="1" style="border-collapse: collapse;">
            <tr>
                <th><b>No</b></th>
                <th><b>Student Number</b></th>
                <th><b>Student name</b></th>
                <th><b>Predicate</b></th>
            </tr>
            <% 
                if(studentsPassed != null && !studentsPassed.isEmpty()) {
                    for(int i = 0; i < studentsPassed.size(); i++){
                        String studentNr = studentsPassed.get(i).getStudentNumber();
                        String nameOfStudent = studentsPassed.get(i).getSurname();
                        Integer predicate = studentsPassed.get(i).getPredicateMark();
            %>
            <tr>
                <td><%=(i+1)%></td>
                <td><%=studentNr%></td>
                <td><%=nameOfStudent%></td>
                <td><%=predicate%></td>
            </tr>
            <%      }
                } else { %>
            <tr>
                <td colspan="4">No students have passed yet.</td>
            </tr>
            <% } %>
        </table>
        
        <br><br>
        
        <%-- Failed Students --%>
        <p>All student <b>Failed</b> displayed below:</p>
        <table border="1" style="border-collapse: collapse;">
            <tr>
                <th><b>No</b></th>
                <th><b>Student Number</b></th>
                <th><b>Student name</b></th>
                <th><b>Predicate</b></th>
            </tr>
            <% 
                if(studentsFailed != null && !studentsFailed.isEmpty()) {
                    for(int i = 0; i < studentsFailed.size(); i++){
                        String studentNr = studentsFailed.get(i).getStudentNumber();
                        String nameOfStudent = studentsFailed.get(i).getSurname();
                        Integer predicate = studentsFailed.get(i).getPredicateMark();
            %>
            <tr>
                <td><%=(i+1)%></td>
                <td><%=studentNr%></td>
                <td><%=nameOfStudent%></td>
                <td><%=predicate%></td>
            </tr>
            <%      }
                } else { %>
            <tr>
                <td colspan="4">No students have failed yet.</td>
            </tr>
            <% } %>
        </table>
        
        <br><br>
        
        <%-- Supplementary Students --%>
        <p>All student <b>Supplementary</b> displayed below:</p>
        <table border="1" style="border-collapse: collapse;">
            <tr>
                <th><b>No</b></th>
                <th><b>Student Number</b></th>
                <th><b>Student name</b></th>
                <th><b>Predicate</b></th>
            </tr>
            <% 
                if(studentsSupp != null && !studentsSupp.isEmpty()) {
                    for(int i = 0; i < studentsSupp.size(); i++){
                        String studentNr = studentsSupp.get(i).getStudentNumber();
                        String nameOfStudent = studentsSupp.get(i).getSurname();
                        Integer predicate = studentsSupp.get(i).getPredicateMark();
            %>
            <tr>
                <td><%=(i+1)%></td>
                <td><%=studentNr%></td>
                <td><%=nameOfStudent%></td>
                <td><%=predicate%></td>
            </tr>
            <%      }
                } else { %>
            <tr>
                <td colspan="4">No students are on supplementary yet.</td>
            </tr>
            <% } %>
        </table>
        
        <p>
            Please select an option below:
        </p>
        <ul>
            <li>
                Press <a href="get_details.jsp">here</a> to enter student.
            </li>
            <li>
                Press <a href="EnSessionServlet.do">here</a> to end session.
            </li>
        </ul>
    </body>
</html>