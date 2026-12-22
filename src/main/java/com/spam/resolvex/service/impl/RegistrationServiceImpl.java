package com.spam.resolvex.service.impl;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.spam.resolvex.dao.UserDao;
import com.spam.resolvex.dto.RegistrationDTO;
import com.spam.resolvex.entity.User;
import com.spam.resolvex.enums.UserRole;
import com.spam.resolvex.service.RegistrationService;

@Service
public class RegistrationServiceImpl implements RegistrationService {

	private final UserDao userDAO;

	private final PasswordEncoder passwordEncoder;

	public RegistrationServiceImpl(UserDao userDAO, PasswordEncoder passwordEncoder) {

		this.userDAO = userDAO;
		this.passwordEncoder = passwordEncoder;
	}

	@Override
	@Transactional
	public void registerCitizen(RegistrationDTO dto) {

		String email = dto.getEmail().trim().toLowerCase();

		// Check duplicate email
		if (userDAO.existsByEmail(email)) {

			throw new IllegalArgumentException("This email is already registered.");
		}

		// Create entity
		User user = new User();

		user.setFullName(dto.getFullName().trim());

		user.setEmail(email);

		user.setPhone(dto.getPhone());

		// Encrypt password
		user.setPassword(passwordEncoder.encode(dto.getPassword()));

		// Assign role from backend
		user.setRole(UserRole.CITIZEN);

		// Citizen preferences
		user.setAnonymousDisplay(dto.isAnonymousDisplay());

		user.setActive(true);

		// Department remains null

		// Save using Hibernate DAO
		userDAO.save(user);
	}
}