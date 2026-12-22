package com.spam.resolvex.controller;

import java.security.Principal;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.spam.resolvex.dao.UserDao;
import com.spam.resolvex.entity.User;

@Controller
public class ProfileController {

	private final UserDao userDAO;

	public ProfileController(UserDao userDAO) {

		this.userDAO = userDAO;
	}

	@GetMapping("/profile")
	public String showProfile(Principal principal, Model model) {

		User user = userDAO.findByEmail(principal.getName());

		if (user == null) {
			return "redirect:/login";
		}

		model.addAttribute("user", user);

		return "profile";
	}
}
