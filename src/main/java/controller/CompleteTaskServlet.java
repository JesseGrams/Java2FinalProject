package controller;

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import model.Task;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.ArrayList;

/**
 *
 * @author jg408
 */
@WebServlet("/CompleteTaskServlet")
public class CompleteTaskServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int index = Integer.parseInt(request.getParameter("index"));

        HttpSession session = request.getSession();

        ArrayList<Task> tasks =
            (ArrayList<Task>) session.getAttribute("tasks");

        ArrayList<Task> completed =
            (ArrayList<Task>) session.getAttribute("completedTasks");

        if (completed == null) {
            completed = new ArrayList<>();
        }

        completed.add(tasks.remove(index));

        session.setAttribute("completedTasks", completed);
        response.sendRedirect("myTasks.jsp");
    }
}
