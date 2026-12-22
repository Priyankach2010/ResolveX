package com.spam.resolvex.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class DashboardController {

    @GetMapping("/citizen/dashboard")
    public String citizenDashboard() {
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