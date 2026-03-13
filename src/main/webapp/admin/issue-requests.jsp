<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.library.entity.User" %>
        <%@ page import="com.library.dao.IssueBookDAO" %>
            <%@ page import="com.library.entity.IssueBook" %>
                <%@ page import="java.util.List" %>
                    <% User user=(User) session.getAttribute("user"); if(user==null ||
                        !"admin".equalsIgnoreCase(user.getRole())) { response.sendRedirect("../login.jsp"); return; }
                        IssueBookDAO dao=new IssueBookDAO(); List<IssueBook> requests =
                        dao.getIssueBookByStatus("REQUESTED");
                        %>
                        <!DOCTYPE html>
                        <html>

                        <head>
                            <title>Issue Requests</title>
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
                                            <li class="nav-item"><a class="nav-link" href="view-books.jsp">Manage
                                                    Books</a></li>
                                            <li class="nav-item"><a class="nav-link active"
                                                    href="issue-requests.jsp">Issue Requests</a></li>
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
                                <h3 class="text-center">Pending Book Requests</h3>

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
                                                    <thead class="table-dark">
                                                        <tr>
                                                            <th>Req ID</th>
                                                            <th>Book Title</th>
                                                            <th>Student Name</th>
                                                            <th>Request Date</th>
                                                            <th>Action</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <% for(IssueBook ib : requests) { %>
                                                            <tr>
                                                                <td>
                                                                    <%= ib.getId() %>
                                                                </td>
                                                                <td>
                                                                    <%= ib.getBook().getTitle() %>
                                                                </td>
                                                                <td>
                                                                    <%= ib.getStudentName() %>
                                                                </td>
                                                                <td>
                                                                    <%= ib.getIssueDate() %>
                                                                </td>
                                                                <td>
                                                                    <a href="../issue?action=approve&id=<%= ib.getId() %>"
                                                                        class="btn btn-success btn-sm">Approve</a>
                                                                </td>
                                                            </tr>
                                                            <% } %>
                                                                <% if(requests.isEmpty()) { %>
                                                                    <tr>
                                                                        <td colspan="5" class="text-center">No Pending
                                                                            Requests</td>
                                                                    </tr>
                                                                    <% } %>
                                                    </tbody>
                                                </table>
                            </div>
                        </body>

                        </html>