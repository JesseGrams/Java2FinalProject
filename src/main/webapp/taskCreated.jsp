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
    <title>Task Created</title>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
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

<div class="container mt-5">

    <div class="alert alert-success">
        <h2>Task Created Successfully!</h2>
    </div>

    <div class="card p-4 shadow">
        <h4>Task Title:</h4>
        <p>${taskTitle}</p>

        <h4>Due Date:</h4>
        <p>${taskDueDate}</p>
    </div>

    <a href="myTasks.jsp" class="btn btn-primary mt-4">Go to My Tasks</a>
    <a href="createTask.jsp" class="btn btn-secondary mt-2">Create Another Task</a>

</div>

</body>
</html>
