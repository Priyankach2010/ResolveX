
package com.spam.resolvex.dao.impl;

import java.util.List;

import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import com.spam.resolvex.dao.UserDao;
import com.spam.resolvex.entity.User;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;

@Repository
public class UserDaoImpl implements UserDao {

    @PersistenceContext
    private EntityManager entityManager;

    @Override
    @Transactional
    public void save(User user) {
        entityManager.persist(user);
    }

    @Override
    @Transactional(readOnly = true)
    public boolean existsByEmail(String email) {

        Long count = entityManager.createQuery(
                "SELECT COUNT(u.userId) FROM User u WHERE u.email = :email",
                Long.class)
                .setParameter("email", email)
                .getSingleResult();

        return count > 0;
    }

    @Override
    @Transactional(readOnly = true)
    public User findByEmail(String email) {

        List<User> users = entityManager.createQuery(
                "FROM User u WHERE u.email = :email",
                User.class)
                .setParameter("email", email)
                .setMaxResults(1)
                .getResultList();

        return users.isEmpty() ? null : users.get(0);
    }
}
