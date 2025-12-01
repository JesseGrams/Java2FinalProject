package controller;

import model.Task;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.*;
import java.util.ArrayList;
import model.Task;

@WebServlet("/CreateTaskServlet")
public class CreateTaskServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("title");
        String dueDate = request.getParameter("dueDate");

        HttpSession session = request.getSession();

        // IMPORTANT: attribute name MUST be "tasks"
        ArrayList<Task> tasks =
                (ArrayList<Task>) session.getAttribute("tasks");

        if (tasks == null) {
            tasks = new ArrayList<>();
        }

        tasks.add(new Task(title, dueDate));

        // SET BACK INTO SESSION
        session.setAttribute("tasks", tasks);

        // Redirect (not forward)
        response.sendRedirect("myTasks.jsp");
    }
}