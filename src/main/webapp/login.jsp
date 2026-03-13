<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Login - Library</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>

    <body class="bg-light">
        <div class="container mt-5">
            <div class="row justify-content-center">

                <div class="col-md-5">
                    <div class="card shadow">
                        <div class="card-header bg-primary text-white text-center">
                            <h4>Login</h4>
                        </div>
                        <div class="card-body">
                            <% if(request.getParameter("error") !=null) { %>
                                <div class="alert alert-danger">
                                    <%= request.getParameter("error") %>
                                </div>
                                <% } %>
                                    <% if(request.getParameter("success") !=null) { %>
                                        <div class="alert alert-success">
                                            <%= request.getParameter("success") %>
                                        </div>
                                        <% } %>
                                            <form action="auth" method="post">
                                                <input type="hidden" name="action" value="login">
                                                <div class="mb-3">
                                                    <label class="form-label">Username</label>
                                                    <input type="text" name="username" class="form-control" required>
                                                </div>
                                                <div class="mb-3">
                                                    <label class="form-label">Password</label>
                                                    <input type="password" name="password" class="form-control"
                                                        required>
                                                </div>
                                                <button type="submit" class="btn btn-primary w-100">Login</button>
                                            </form>
                        </div>
                    </div>
                </div>


            </div>
        </div>
    </body>

    </html>