<%-- 
    Document   : myTasks
    Created on : Nov 2, 2025, 8:11:20 PM
    Author     : jg408
--%>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>



<!DOCTYPE html>
<html>
    <head>
         <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="taskmanagement.css">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        <title>myTasks</title>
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
        <div class="container mt-4">
    <h2>My Tasks</h2>

<c:choose>
    <c:when test="${empty sessionScope.tasks}">
        <div class="alert alert-info">No tasks available.</div>
    </c:when>

    <c:otherwise>
        <table class="table table-bordered">
            <tr>
                <th>Title</th>
                <th>Due Date</th>
                <th>Actions</th>
            </tr>

            <c:forEach var="task" items="${sessionScope.tasks}" varStatus="status">
                <tr>
                    <td>${task.title}</td>
                    <td>${task.dueDate}</td>
                    <td class="d-flex gap-2">
                        <form method="post" action="CompleteTaskServlet">
                            <input type="hidden" name="index" value="${status.index}">
                            <button class="btn btn-success btn-sm">Complete</button>
                        </form>
                        <form method="post" action="DeleteTaskServlet">
                            <input type="hidden" name="index" value="${status.index}">
                            <button class="btn btn-danger btn-sm">Delete</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </c:otherwise>
</c:choose>

</div>
</body>
</html>