<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.library.entity.User" %>
        <%@ page import="com.library.dao.BookDAO" %>
            <%@ page import="com.library.entity.Book" %>
                <%@ page import="java.util.List" %>
                    <% User user=(User) session.getAttribute("user"); if(user==null ||
                        !"student".equalsIgnoreCase(user.getRole())) { response.sendRedirect("../login.jsp"); return; }
                        BookDAO bookDAO=new BookDAO(); List<Book> books = bookDAO.getAllBooks();
                        %>
                        <!DOCTYPE html>
                        <html>

                        <head>
                            <title>Browse Books</title>
                            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
                                rel="stylesheet">
                        </head>

                        <body>
                            <nav class="navbar navbar-expand-lg navbar-primary bg-primary">
                                <div class="container-fluid">
                                    <a class="navbar-brand text-white" href="dashboard.jsp">Student Panel</a>
                                    <div class="collapse navbar-collapse">
                                        <ul class="navbar-nav me-auto">
                                            <li class="nav-item"><a class="nav-link text-white"
                                                    href="dashboard.jsp">Dashboard</a></li>
                                            <li class="nav-item"><a class="nav-link active text-white"
                                                    href="view-books.jsp">Browse Books</a></li>
                                            <li class="nav-item"><a class="nav-link text-white" href="my-books.jsp">My
                                                    Books</a></li>
                                        </ul>
                                        <div class="d-flex">
                                            <span class="text-white me-3 mt-2">Welcome, <%= user.getUsername() %></span>
                                            <a href="../auth?action=logout" class="btn btn-light btn-sm">Logout</a>
                                        </div>
                                    </div>
                                </div>
                            </nav>

                            <div class="container mt-5">
                                <h3 class="text-center">Available Books</h3>

                                <% if(request.getParameter("success") !=null) { %>
                                    <div class="alert alert-success">
                                        <%= request.getParameter("success") %>
                                    </div>
                                    <% } %>
                                        <% if(request.getParameter("error") !=null) { %>
                                            <div class="alert alert-danger">
                                                <%= request.getParameter("error") %>
                                            </div>
                                            <% } %>

                                                <table class="table table-bordered table-striped mt-4">
                                                    <thead class="table-primary">
                                                        <tr>
                                                            <th>Book Title</th>
                                                            <th>Author</th>
                                                            <th>Availability</th>
                                                            <th>Action</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <% for(Book b : books) { %>
                                                            <tr>
                                                                <td>
                                                                    <%= b.getTitle() %>
                                                                </td>
                                                                <td>
                                                                    <%= b.getAuthor() %>
                                                                </td>
                                                                <td>
                                                                    <% if(b.getQuantity()> 0) { %>
                                                                        <span class="badge bg-success">Available (<%=
                                                                                b.getQuantity() %>)</span>
                                                                        <% } else { %>
                                                                            <span class="badge bg-danger">Out of
                                                                                Stock</span>
                                                                            <% } %>
                                                                </td>
                                                                <td>
                                                                    <form action="../issue" method="post"
                                                                        class="d-inline">
                                                                        <input type="hidden" name="action"
                                                                            value="request">
                                                                        <input type="hidden" name="bookId"
                                                                            value="<%= b.getId() %>">
                                                                        <input type="hidden" name="studentName"
                                                                            value="<%= user.getUsername() %>">
                                                                        <button type="submit"
                                                                            class="btn btn-primary btn-sm" <%
                                                                            if(b.getQuantity()==0)
                                                                            out.print("disabled"); %>>Request
                                                                            Book</button>
                                                                    </form>
                                                                </td>
                                                            </tr>
                                                            <% } %>
                                                    </tbody>
                                                </table>
                            </div>
                        </body>

                        </html>