package com.spam.resolvex.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.InitBinder;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.spam.resolvex.dto.RegistrationDTO;
import com.spam.resolvex.service.RegistrationService;
import com.spam.resolvex.validator.RegistrationValidator;

import jakarta.validation.Valid;

@Controller
public class RegistrationController {

    private final RegistrationService registrationService;

    private final RegistrationValidator registrationValidator;

    public RegistrationController(
            RegistrationService registrationService,
            RegistrationValidator registrationValidator) {

        this.registrationService = registrationService;
        this.registrationValidator = registrationValidator;
    }

    @InitBinder("registrationDTO")
    public void initBinder(WebDataBinder binder) {

        binder.addValidators(registrationValidator);
    }

    @GetMapping("/register")
    public String showRegistrationPage(Model model) {

        model.addAttribute(
            "registrationDTO",
            new RegistrationDTO()
        );

        return "registration";
    }

    @PostMapping("/register")
    public String registerCitizen(
            @Valid @ModelAttribute("registrationDTO")
            RegistrationDTO dto,
            BindingResult result,
            Model model) {

        if (result.hasErrors()) {

            return "registration";
        }

        try {

            registrationService.registerCitizen(dto);

            return "redirect:/login?registered";

        } catch (IllegalArgumentException ex) {

            model.addAttribute(
                "registrationError",
                ex.getMessage()
            );

            return "registration";
        }
    }
}
