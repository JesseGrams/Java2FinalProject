<%-- 
    Document   : createTask
    Created on : Nov 2, 2025, 8:12:29 PM
    Author     : jg408
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
    <head>
         <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="taskmanagement.css">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        <title>Create Task</title>
    </head>
    <body>
       <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container-fluid">

        <a class="navbar-brand" href="index.jsp">Task Manager</a>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="myTasks.jsp">My Tasks</a></li>
                <li class="nav-item"><a class="nav-link" href="completedTasks.jsp">Completed Tasks</a></li>
                <li class="nav-item"><a class="nav-link" href="createTask.jsp">Create Task</a></li>

                <% 
                    String user = (String) session.getAttribute("username"); 
                    if (user != null) { 
                %>
                    <li class="nav-item"><span class="nav-link">Hello, <%= user %></span></li>
                    <li class="nav-item"><a class="nav-link" href="LogoutServlet">Logout</a></li>
                <% } else { %>
                    <li class="nav-item"><a class="nav-link" href="login.jsp">Sign In</a></li>
                <% } %>

            </ul>
        </div>
    </div>
</nav>
        <h1>Create Task</h1>
        <form action="CreateTaskServlet" method="post">

        <label for="title">Task Title:</label><br>
        <input type="text" class="form-control" name="title" id="title" required><br>

        <label for="dueDate">Due Date:</label><br>
        <input type="date" class="form-control" name="dueDate" id="dueDate" required><br>

        <button type="submit" class="btn btn-success mt-3">Submit Task</button>
    </form>
    </body>
</html>
