<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.library.entity.User" %>
        <% User user=(User) session.getAttribute("user"); if(user==null || !"admin".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("../login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Admin Dashboard</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            </head>

            <body>
                <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
                    <div class="container-fluid">
                        <a class="navbar-brand" href="dashboard.jsp">Admin Panel</a>
                        <div class="collapse navbar-collapse">
                            <ul class="navbar-nav me-auto">
                                <li class="nav-item"><a class="nav-link active" href="dashboard.jsp">Dashboard</a></li>
                                <li class="nav-item"><a class="nav-link" href="add-book.jsp">Add Book</a></li>
                                <li class="nav-item"><a class="nav-link" href="view-books.jsp">Manage Books</a></li>
                                <li class="nav-item"><a class="nav-link" href="issue-requests.jsp">Issue Requests</a>
                                </li>
                                <li class="nav-item"><a class="nav-link" href="issued-books.jsp">Issued Books</a></li>
                            </ul>
                            <div class="d-flex">
                                <span class="text-white me-3 mt-2">Welcome, <%= user.getUsername() %></span>
                                <a href="../auth?action=logout" class="btn btn-danger btn-sm">Logout</a>
                            </div>
                        </div>
                    </div>
                </nav>

                <div class="container mt-5">
                    <h2 class="text-center">Admin Dashboard</h2>
                    <div class="row mt-4">
                        <div class="col-md-3">
                            <div class="card bg-info text-white text-center">
                                <div class="card-body">
                                    <h5>Books Management</h5>
                                    <a href="view-books.jsp" class="btn btn-light btn-sm mt-3">View</a>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card bg-warning text-dark text-center">
                                <div class="card-body">
                                    <h5>Issue Requests</h5>
                                    <a href="issue-requests.jsp" class="btn btn-dark btn-sm mt-3">View</a>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card bg-success text-white text-center">
                                <div class="card-body">
                                    <h5>Issued Books</h5>
                                    <a href="issued-books.jsp" class="btn btn-light btn-sm mt-3">View</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </body>

            </html>