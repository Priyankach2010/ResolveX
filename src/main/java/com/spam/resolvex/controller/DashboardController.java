package com.spam.resolvex.controller;

import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.spam.resolvex.security.CustomUserDetails;

@Controller
public class DashboardController {

    @GetMapping("/citizen/dashboard")
    public String citizenDashboard(
            @AuthenticationPrincipal CustomUserDetails userDetails,
            Model model) {

        model.addAttribute("citizen", userDetails.getUser());
        model.addAttribute("citizenName",
                userDetails.getUser().getFullName());

        return "citizen/dashboard";
    }

    @GetMapping("/officer/dashboard")
    public String officerDashboard() {
        return "officer/dashboard";
    }

    @GetMapping("/admin/dashboard")
    public String adminDashboard() {
        return "admin/dashboard";
    }
}