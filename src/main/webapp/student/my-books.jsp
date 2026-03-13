<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.library.entity.User" %>
        <%@ page import="com.library.dao.IssueBookDAO" %>
            <%@ page import="com.library.entity.IssueBook" %>
                <%@ page import="java.util.List" %>
                    <% User user=(User) session.getAttribute("user"); if(user==null ||
                        !"student".equalsIgnoreCase(user.getRole())) { response.sendRedirect("../login.jsp"); return; }
                        IssueBookDAO dao=new IssueBookDAO(); List<IssueBook> myBooks =
                        dao.getIssueBooksByUser(user.getUsername());
                        %>
                        <!DOCTYPE html>
                        <html>

                        <head>
                            <title>My Books</title>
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
                                            <li class="nav-item"><a class="nav-link text-white"
                                                    href="view-books.jsp">Browse Books</a></li>
                                            <li class="nav-item"><a class="nav-link active text-white"
                                                    href="my-books.jsp">My Books</a></li>
                                        </ul>
                                        <div class="d-flex">
                                            <span class="text-white me-3 mt-2">Welcome, <%= user.getUsername() %></span>
                                            <a href="../auth?action=logout" class="btn btn-light btn-sm">Logout</a>
                                        </div>
                                    </div>
                                </div>
                            </nav>

                            <div class="container mt-5">
                                <h3 class="text-center">My Book Requests and Issues</h3>

                                <table class="table table-bordered table-striped mt-4">
                                    <thead class="table-primary">
                                        <tr>
                                            <th>Book Title</th>
                                            <th>Author</th>
                                            <th>Request Date</th>
                                            <th>Issue Date</th>
                                            <th>Return Date</th>
                                            <th>Status</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% for(IssueBook ib : myBooks) { %>
                                            <tr>
                                                <td>
                                                    <%= ib.getBook().getTitle() %>
                                                </td>
                                                <td>
                                                    <%= ib.getBook().getAuthor() %>
                                                </td>
                                                <td>
                                                    <%= ib.getIssueDate() %>
                                                        <!-- Initially stores request date, updated on issue -->
                                                </td>
                                                <td>
                                                    <%= (ib.getStatus() !=null && (ib.getStatus().equals("ISSUED") ||
                                                        ib.getStatus().equals("RETURNED"))) ? ib.getIssueDate() : "-" %>
                                                </td>
                                                <td>
                                                    <%= (ib.getReturnDate() !=null) ? ib.getReturnDate() : "-" %>
                                                </td>
                                                <td>
                                                    <% if(ib.getStatus() !=null && ib.getStatus().equals("REQUESTED")) {
                                                        %>
                                                        <span class="badge bg-warning text-dark">Pending</span>
                                                        <% } else if(ib.getStatus() !=null &&
                                                            ib.getStatus().equals("ISSUED")) { %>
                                                            <span class="badge bg-success">Issued</span>
                                                            <% } else if(ib.getStatus() !=null &&
                                                                ib.getStatus().equals("RETURNED")) { %>
                                                                <span class="badge bg-secondary">Returned</span>
                                                                <% } else { %>
                                                                    <span class="badge bg-info">Unknown</span>
                                                                    <% } %>
                                                </td>
                                            </tr>
                                            <% } %>
                                                <% if(myBooks.isEmpty()) { %>
                                                    <tr>
                                                        <td colspan="6" class="text-center">You haven't requested any
                                                            books yet.</td>
                                                    </tr>
                                                    <% } %>
                                    </tbody>
                                </table>
                            </div>
                        </body>

                        </html>