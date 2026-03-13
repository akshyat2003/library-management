<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.library.entity.User" %>
        <%@ page import="com.library.dao.BookDAO" %>
            <%@ page import="com.library.entity.Book" %>
                <%@ page import="java.util.List" %>
                    <% User user=(User) session.getAttribute("user"); if(user==null ||
                        !"admin".equalsIgnoreCase(user.getRole())) { response.sendRedirect("../login.jsp"); return; }
                        BookDAO bookDAO=new BookDAO(); List<Book> books = bookDAO.getAllBooks();
                        %>
                        <!DOCTYPE html>
                        <html>

                        <head>
                            <title>Manage Books</title>
                            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
                                rel="stylesheet">
                        </head>

                        <body>
                            <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
                                <div class="container-fluid">
                                    <a class="navbar-brand" href="dashboard.jsp">Admin Panel</a>
                                    <div class="collapse navbar-collapse">
                                        <ul class="navbar-nav me-auto">
                                            <li class="nav-item"><a class="nav-link" href="dashboard.jsp">Dashboard</a>
                                            </li>
                                            <li class="nav-item"><a class="nav-link" href="add-book.jsp">Add Book</a>
                                            </li>
                                            <li class="nav-item"><a class="nav-link active" href="view-books.jsp">Manage
                                                    Books</a></li>
                                            <li class="nav-item"><a class="nav-link" href="issue-requests.jsp">Issue
                                                    Requests</a></li>
                                            <li class="nav-item"><a class="nav-link" href="issued-books.jsp">Issued
                                                    Books</a></li>
                                        </ul>
                                        <div class="d-flex">
                                            <span class="text-white me-3 mt-2">Welcome, <%= user.getUsername() %></span>
                                            <a href="../auth?action=logout" class="btn btn-danger btn-sm">Logout</a>
                                        </div>
                                    </div>
                                </div>
                            </nav>

                            <div class="container mt-5">
                                <h3 class="text-center">Manage Books</h3>

                                <% if(request.getParameter("success") !=null) { %>
                                    <div class="alert alert-success">
                                        <%= request.getParameter("success") %>
                                    </div>
                                    <% } %>

                                        <table class="table table-bordered table-striped mt-4">
                                            <thead class="table-dark">
                                                <tr>
                                                    <th>ID</th>
                                                    <th>Book Title</th>
                                                    <th>Author</th>
                                                    <th>Quantity</th>
                                                    <th>Actions</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% for(Book b : books) { %>
                                                    <tr>
                                                        <td>
                                                            <%= b.getId() %>
                                                        </td>
                                                        <td>
                                                            <%= b.getTitle() %>
                                                        </td>
                                                        <td>
                                                            <%= b.getAuthor() %>
                                                        </td>
                                                        <td>
                                                            <%= b.getQuantity() %>
                                                        </td>
                                                        <td>
                                                            <a href="edit-book.jsp?id=<%= b.getId() %>"
                                                                class="btn btn-warning btn-sm">Edit</a>
                                                            <a href="../book?action=delete&id=<%= b.getId() %>"
                                                                class="btn btn-danger btn-sm"
                                                                onclick="return confirm('Are you sure?')">Delete</a>
                                                        </td>
                                                    </tr>
                                                    <% } %>
                                            </tbody>
                                        </table>
                            </div>
                        </body>

                        </html>