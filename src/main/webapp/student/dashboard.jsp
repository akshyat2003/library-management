<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.library.entity.User" %>
        <% User user=(User) session.getAttribute("user"); if(user==null || !"student".equalsIgnoreCase(user.getRole()))
            { response.sendRedirect("../login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Student Dashboard</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            </head>

            <body>
                <nav class="navbar navbar-expand-lg navbar-primary bg-primary">
                    <div class="container-fluid">
                        <a class="navbar-brand text-white" href="dashboard.jsp">Student Panel</a>
                        <div class="collapse navbar-collapse">
                            <ul class="navbar-nav me-auto">
                                <li class="nav-item"><a class="nav-link active text-white"
                                        href="dashboard.jsp">Dashboard</a></li>
                                <li class="nav-item"><a class="nav-link text-white" href="view-books.jsp">Browse
                                        Books</a></li>
                                <li class="nav-item"><a class="nav-link text-white" href="my-books.jsp">My Books</a>
                                </li>
                            </ul>
                            <div class="d-flex">
                                <span class="text-white me-3 mt-2">Welcome, <%= user.getUsername() %></span>
                                <a href="../auth?action=logout" class="btn btn-light btn-sm">Logout</a>
                            </div>
                        </div>
                    </div>
                </nav>

                <div class="container mt-5">
                    <h2 class="text-center">Student Dashboard</h2>
                    <div class="row mt-4 justify-content-center">
                        <div class="col-md-4">
                            <div class="card bg-info text-white text-center">
                                <div class="card-body">
                                    <h5>Browse Available Books</h5>
                                    <p>Search and request books to read.</p>
                                    <a href="view-books.jsp" class="btn btn-light btn-sm mt-3">Browse</a>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card bg-success text-white text-center">
                                <div class="card-body">
                                    <h5>My Books</h5>
                                    <p>Check status of requested and issued books.</p>
                                    <a href="my-books.jsp" class="btn btn-light btn-sm mt-3">View</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </body>

            </html>