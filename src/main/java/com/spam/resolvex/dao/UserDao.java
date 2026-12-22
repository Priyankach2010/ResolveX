
package com.spam.resolvex.dao;

import com.spam.resolvex.entity.User;

public interface UserDao {

    // Save a new user
    void save(User user);

    // Check whether email already exists
    boolean existsByEmail(String email);

    // Find user using email
    User findByEmail(String email);

}
