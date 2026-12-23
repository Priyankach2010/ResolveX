
package com.spam.resolvex.dao.impl;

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
    public void save(User user) {
        entityManager.persist(user);
    }

    @Override
    public boolean existsByEmail(String email) {

        Long count = entityManager.createQuery(
                "SELECT COUNT(u.userId) FROM User u WHERE u.email = :email",
                Long.class)
                .setParameter("email", email)
                .getSingleResult();

        return count > 0;
    }

    @Override
    public User findByEmail(String email) {

        return entityManager.createQuery(
                "FROM User u WHERE u.email = :email",
                User.class)
                .setParameter("email", email)
                .getResultStream()
                .findFirst()
                .orElse(null);
    }
}
