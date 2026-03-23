/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package za.ac.tut.web;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import za.ac.tut.model.bl.StudentObject;

/**
 *
 * @author Administrator
 */
public class GetDetailsServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        //get Session
        HttpSession session = request.getSession();
        
        try {
            //get parameters
            String studentNr = request.getParameter("studentNr");
            String nameOfStudent = request.getParameter("nameOfStudent");
            String predicateStr = request.getParameter("predicate");
            
            // Validate student number is numeric
            if(!studentNr.matches("\\d+")) {
                request.setAttribute("errorMessage", "Error: Student number must contain only digits!");
                request.getRequestDispatcher("error.jsp").forward(request, response);
                return;
            }
            
            // Validate student number is 9 digits
            if(studentNr.length() != 9) {
                request.setAttribute("errorMessage", "Error: Student number must be exactly 9 digits long!");
                request.getRequestDispatcher("error.jsp").forward(request, response);
                return;
            }
            
            // Validate predicate is numeric
            if(!predicateStr.matches("-?\\d+")) {
                request.setAttribute("errorMessage", "Error: Predicate mark must be a number!");
                request.getRequestDispatcher("error.jsp").forward(request, response);
                return;
            }
            
            Integer predicate = Integer.parseInt(predicateStr);
            
            // Validate predicate range
            if(predicate < 0 || predicate > 100) {
                request.setAttribute("errorMessage", "Error: Predicate mark must be between 0 and 100!");
                request.getRequestDispatcher("error.jsp").forward(request, response);
                return;
            }
            
            // Create student object
            StudentObject student = new StudentObject(studentNr, nameOfStudent, predicate);
            
            // Set request attributes for outcome.jsp
            request.setAttribute("studentNr", studentNr);
            request.setAttribute("nameOfStudent", nameOfStudent);
            request.setAttribute("predicate", predicate);
            
            // Update session
            updateSession(session, predicate, student);
            
            // Forward to outcome page
            request.getRequestDispatcher("outcome.jsp").forward(request, response);
            
        } catch(NumberFormatException e) {
            request.setAttribute("errorMessage", "Error: Invalid numeric format!");
            request.getRequestDispatcher("error.jsp").forward(request, response);
        } catch(Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    private void updateSession(HttpSession session, Integer predicate, StudentObject student) {
        Integer totalNumberOfStudent = (Integer)session.getAttribute("totalNumberOfStudent");
        Integer totalNumberOfStudentFailed = (Integer)session.getAttribute("totalNumberOfStudentFailed");
        Integer totalNumberSupp = (Integer)session.getAttribute("totalNumberSupp");
        Integer totalNumberOfStudentPassed = (Integer)session.getAttribute("totalNumberOfStudentPassed");
        List<StudentObject> studentsFailed = (List<StudentObject>)session.getAttribute("studentsFailed");
        List<StudentObject> studentsSupp = (List<StudentObject>)session.getAttribute("studentsSupp");
        List<StudentObject> studentsPassed = (List<StudentObject>)session.getAttribute("studentsPassed");
        
        if(predicate >= 40 && predicate <= 49){
            totalNumberOfStudentFailed++;
            studentsFailed.add(student);
        } else if(predicate >= 50 && predicate <= 59){
            totalNumberSupp++;
            studentsSupp.add(student);
        } else if(predicate >= 60){
            totalNumberOfStudentPassed++;
            studentsPassed.add(student);
        }
        
        totalNumberOfStudent++;
        
        session.setAttribute("totalNumberOfStudent", totalNumberOfStudent);
        session.setAttribute("totalNumberOfStudentFailed", totalNumberOfStudentFailed);
        session.setAttribute("totalNumberSupp", totalNumberSupp);
        session.setAttribute("totalNumberOfStudentPassed", totalNumberOfStudentPassed);
        session.setAttribute("studentsFailed", studentsFailed);
        session.setAttribute("studentsSupp", studentsSupp);
        session.setAttribute("studentsPassed", studentsPassed);
    }
}