package com.library.dao;

import com.library.entity.IssueBook;
import com.library.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.util.List;

public class IssueBookDAO {

    public void saveIssueBook(IssueBook issueBook) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.save(issueBook);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
        }
    }

    public void updateIssueBook(IssueBook issueBook) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.update(issueBook);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
        }
    }

    public IssueBook getIssueBookById(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(IssueBook.class, id);
        }
    }

    @SuppressWarnings("unchecked")
    public List<IssueBook> getIssueBookByStatus(String status) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<IssueBook> query = session.createQuery("FROM IssueBook WHERE status = :status");
            query.setParameter("status", status);
            return query.list();
        }
    }

    @SuppressWarnings("unchecked")
    public List<IssueBook> getIssueBooksByUser(String studentName) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<IssueBook> query = session.createQuery("FROM IssueBook WHERE studentName = :studentName");
            query.setParameter("studentName", studentName);
            return query.list();
        }
    }
}
