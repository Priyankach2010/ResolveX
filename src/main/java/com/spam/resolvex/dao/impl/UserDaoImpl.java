
package com.spam.resolvex.dao.impl;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.spam.resolvex.dao.UserDao;
import com.spam.resolvex.entity.User;

@Repository
public class UserDaoImpl implements UserDao {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(User user) {

        Session session = sessionFactory.getCurrentSession();

        session.persist(user);
    }

    @Override
    public boolean existsByEmail(String email) {

        Session session = sessionFactory.getCurrentSession();

        Long count = session.createQuery(
                "SELECT COUNT(u.userId) FROM User u WHERE u.email = :email",
                Long.class)
                .setParameter("email", email)
                .uniqueResult();

        return count != null && count > 0;
    }

    @Override
    public User findByEmail(String email) {

        Session session = sessionFactory.getCurrentSession();

        return session.createQuery(
                "FROM User u WHERE u.email = :email",
                User.class)
                .setParameter("email", email)
                .uniqueResult();
    }
}
