package com.library.controller;

import com.library.dao.BookDAO;
import com.library.dao.IssueBookDAO;
import com.library.entity.Book;
import com.library.entity.IssueBook;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.Date;

@WebServlet("/issue")
public class IssueBookServlet extends HttpServlet {
    private IssueBookDAO issueBookDAO;
    private BookDAO bookDAO;

    public void init() {
        issueBookDAO = new IssueBookDAO();
        bookDAO = new BookDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("request".equals(action)) {
            int bookId = Integer.parseInt(request.getParameter("bookId"));
            String studentName = request.getParameter("studentName");

            Book book = bookDAO.getBookById(bookId);

            if (book.getQuantity() > 0) {
                IssueBook issue = new IssueBook(book, studentName, new Date(), "REQUESTED");
                issueBookDAO.saveIssueBook(issue);
                response.sendRedirect("student/view-books.jsp?success=Book Requested Successfully");
            } else {
                response.sendRedirect("student/view-books.jsp?error=Book not available");
            }
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("approve".equals(action)) {
            int issueId = Integer.parseInt(request.getParameter("id"));
            IssueBook issue = issueBookDAO.getIssueBookById(issueId);

            Book book = issue.getBook();
            if (book.getQuantity() > 0) {
                book.setQuantity(book.getQuantity() - 1);
                bookDAO.updateBook(book);

                issue.setStatus("ISSUED");
                issue.setIssueDate(new Date());
                issueBookDAO.updateIssueBook(issue);
                response.sendRedirect("admin/issue-requests.jsp?success=Request Approved");
            } else {
                response.sendRedirect("admin/issue-requests.jsp?error=Not enough books available");
            }
        } else if ("return".equals(action)) {
            int issueId = Integer.parseInt(request.getParameter("id"));
            IssueBook issue = issueBookDAO.getIssueBookById(issueId);

            Book book = issue.getBook();
            book.setQuantity(book.getQuantity() + 1);
            bookDAO.updateBook(book);

            issue.setStatus("RETURNED");
            issue.setReturnDate(new Date());
            issueBookDAO.updateIssueBook(issue);

            response.sendRedirect("admin/issued-books.jsp?success=Book Returned");
        }
    }
}
