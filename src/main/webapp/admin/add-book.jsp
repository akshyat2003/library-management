<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.library.entity.User" %>
        <% User user=(User) session.getAttribute("user"); if(user==null || !"admin".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("../login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Add Book</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            </head>

            <body>
                <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
                    <div class="container-fluid">
                        <a class="navbar-brand" href="dashboard.jsp">Admin Panel</a>
                        <div class="collapse navbar-collapse">
                            <ul class="navbar-nav me-auto">
                                <li class="nav-item"><a class="nav-link" href="dashboard.jsp">Dashboard</a></li>
                                <li class="nav-item"><a class="nav-link active" href="add-book.jsp">Add Book</a></li>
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
                    <div class="row justify-content-center">
                        <div class="col-md-6">
                            <div class="card shadow">
                                <div class="card-header bg-primary text-white text-center">
                                    <h4>Add New Book</h4>
                                </div>
                                <div class="card-body">
                                    <form action="../book" method="post">
                                        <input type="hidden" name="action" value="add">
                                        <div class="mb-3">
                                            <label class="form-label">Book Title</label>
                                            <input type="text" name="title" class="form-control" required>
                                        </div>
                                        <div class="mb-3">
                                            <label class="form-label">Author Name</label>
                                            <input type="text" name="author" class="form-control" required>
                                        </div>
                                        <div class="mb-3">
                                            <label class="form-label">Quantity</label>
                                            <input type="number" name="quantity" class="form-control" required min="1">
                                        </div>
                                        <button type="submit" class="btn btn-primary w-100">Add Book</button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </body>

            </html>