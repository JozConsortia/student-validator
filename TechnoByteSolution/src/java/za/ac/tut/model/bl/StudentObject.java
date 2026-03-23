/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package za.ac.tut.model.bl;

import java.io.Serializable;

/**
 *
 * @author Administrator
 */
public class StudentObject implements Serializable {
    private String studentNumber;
    private String surname;
    private Integer predicateMark;

    public StudentObject() {
    }

    public StudentObject(String studentNumber, String surname, Integer predicateMark) {
        this.studentNumber = studentNumber;
        this.surname = surname;
        this.predicateMark = predicateMark;
    }

    public String getStudentNumber() {
        return studentNumber;
    }

    public void setStudentNumber(String studentNumber) {
        this.studentNumber = studentNumber;
    }

    public String getSurname() {
        return surname;
    }

    public void setSurname(String surname) {
        this.surname = surname;
    }

    public Integer getPredicateMark() {
        return predicateMark;
    }

    public void setPredicateMark(Integer predicateMark) {
        this.predicateMark = predicateMark;
    }

    @Override
    public String toString() {
        return "Student Details: Student Number: " + studentNumber + ", Name: " + surname + ", Predicate Mark: " + predicateMark;
    }
}