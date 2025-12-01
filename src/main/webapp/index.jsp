
<!DOCTYPE html>
<html>
    <head>
        <title>Start Page</title>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="taskmanagement.css">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

    </head>
   <body>
<header>
    <h1>Task Management System</h1>
    <p>Stay organized. Stay productive.</p>
</header>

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

<main>
    <h2>Welcome to Your Task Manager</h2>
    <p>
        This web application helps you organize your daily activities efficiently.
        You can create, edit, and delete tasks; sort them into lists; and mark tasks
        as completed when finished. Everything stays securely stored in your account.
    </p>
    <p>
        Whether you're a student, a professional, or someone managing daily goals,
        this Task Management System will help keep you on track.
    </p>

    <a href="login.jsp" class="button">Get Started</a>
</main>

<footer>
    <p>&copy; 2025 Task Management System. All Rights Reserved.</p>
</footer>
</body>
</html>