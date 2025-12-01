<%-- 
    Document   : login
    Created on : Nov 2, 2025, 8:12:44 PM
    Author     : jg408
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>


<!DOCTYPE html>
<html>
    <head>
         <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="taskmanagement.css">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        <title>JSP Page</title>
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
        <h2>Login</h2>

<form method="post" action="LoginServlet" class="mt-3">
    <label>Username:</label>
    <input type="text" name="username" class="form-control" required>

    <label class="mt-2">Password:</label>
    <input type="password" name="password" class="form-control" required>

    <button class="btn btn-primary mt-3">Login</button>
</form>
    </body>
</html>
