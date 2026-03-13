<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.library.entity.User" %>
        <%@ page import="com.library.dao.BookDAO" %>
            <%@ page import="com.library.entity.Book" %>
                <% User user=(User) session.getAttribute("user"); if(user==null ||
                    !"admin".equalsIgnoreCase(user.getRole())) { response.sendRedirect("../login.jsp"); return; } int
                    id=Integer.parseInt(request.getParameter("id")); BookDAO bookDAO=new BookDAO(); Book
                    book=bookDAO.getBookById(id); %>
                    <!DOCTYPE html>
                    <html>

                    <head>
                        <title>Edit Book</title>
                        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
                            rel="stylesheet">
                    </head>

                    <body>
                        <div class="container mt-5">
                            <div class="row justify-content-center">
                                <div class="col-md-6">
                                    <div class="card shadow">
                                        <div class="card-header bg-warning text-dark text-center">
                                            <h4>Edit Book</h4>
                                        </div>
                                        <div class="card-body">
                                            <form action="../book" method="post">
                                                <input type="hidden" name="action" value="update">
                                                <input type="hidden" name="id" value="<%= book.getId() %>">
                                                <div class="mb-3">
                                                    <label class="form-label">Book Title</label>
                                                    <input type="text" name="title" class="form-control"
                                                        value="<%= book.getTitle() %>" required>
                                                </div>
                                                <div class="mb-3">
                                                    <label class="form-label">Author Name</label>
                                                    <input type="text" name="author" class="form-control"
                                                        value="<%= book.getAuthor() %>" required>
                                                </div>
                                                <div class="mb-3">
                                                    <label class="form-label">Quantity</label>
                                                    <input type="number" name="quantity" class="form-control"
                                                        value="<%= book.getQuantity() %>" required min="1">
                                                </div>
                                                <button type="submit" class="btn btn-warning w-100">Update Book</button>
                                                <a href="view-books.jsp" class="btn btn-secondary w-100 mt-2">Cancel</a>
                                            </form>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </body>

                    </html>