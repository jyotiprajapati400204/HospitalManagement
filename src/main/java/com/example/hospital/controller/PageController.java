/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.example.hospital.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

/**
 *
 * @author Jyoti.Prajapati
 */
@Controller
public class PageController {
     @GetMapping("/login")
    public String login() {
        return "login";
    }

    @GetMapping("/admin")
    public String admin() {
        return "admin";
    }

    @GetMapping("/doctor")
    public String doctor() {
        return "doctor";
    }

    @GetMapping("/patient")
    public String patient() {
        return "patient";
    }
}

