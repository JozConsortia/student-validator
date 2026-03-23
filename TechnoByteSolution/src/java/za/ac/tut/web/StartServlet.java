/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package za.ac.tut.web;

import java.io.IOException;
import java.util.ArrayList;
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
public class StartServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        //start session
        HttpSession session = request.getSession(true);
        
        //get parameters
        String name = request.getParameter("name");
        
        //initialise session
        initialiseSession(session, name);
        
        //forward request
        request.getRequestDispatcher("get_details.jsp").forward(request, response);
    }

    private void initialiseSession(HttpSession session, String name) {
        Integer totalNumberOfStudent = 0;
        Integer totalNumberOfStudentFailed = 0;
        Integer totalNumberSupp = 0;
        Integer totalNumberOfStudentPassed = 0;
        List<StudentObject> studentsFailed = new ArrayList<>();
        List<StudentObject> studentsSupp = new ArrayList<>();
        List<StudentObject> studentsPassed = new ArrayList<>();
        
        session.setAttribute("name", name);
        session.setAttribute("totalNumberOfStudent", totalNumberOfStudent);
        session.setAttribute("totalNumberOfStudentFailed", totalNumberOfStudentFailed);
        session.setAttribute("totalNumberSupp", totalNumberSupp);
        session.setAttribute("totalNumberOfStudentPassed", totalNumberOfStudentPassed);
        session.setAttribute("studentsFailed", studentsFailed);
        session.setAttribute("studentsSupp", studentsSupp);
        session.setAttribute("studentsPassed", studentsPassed);
    }
}