package com.library.controller;

import com.library.dao.BookDAO;
import com.library.entity.Book;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/book")
public class BookServlet extends HttpServlet {
    private BookDAO bookDAO;

    public void init() {
        bookDAO = new BookDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            String title = request.getParameter("title");
            String author = request.getParameter("author");
            int quantity = Integer.parseInt(request.getParameter("quantity"));

            Book book = new Book(title, author, quantity);
            bookDAO.saveBook(book);
            response.sendRedirect("admin/view-books.jsp?success=Book Added Successfully");
        } else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Book book = bookDAO.getBookById(id);
            book.setTitle(request.getParameter("title"));
            book.setAuthor(request.getParameter("author"));
            book.setQuantity(Integer.parseInt(request.getParameter("quantity")));

            bookDAO.updateBook(book);
            response.sendRedirect("admin/view-books.jsp?success=Book Updated Successfully");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            bookDAO.deleteBook(id);
            response.sendRedirect("admin/view-books.jsp?success=Book Deleted Successfully");
        }
    }
}
