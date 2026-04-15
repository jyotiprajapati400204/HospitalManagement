/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.example.hospital.controller;
import com.example.hospital.service.DashboardService;
import com.example.hospital.service.PatientService;
import java.util.Map;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;


/**
 *
 * @author Jyoti.Prajapati
 */
@Controller
public class BaseController {

    @Autowired
    private PatientService service;
    @Autowired
    DashboardService dashboardService;

    @RequestMapping(value = {"/login", "/"})
    public String showLoginPage() {
        return "login";
    }

    @GetMapping("/home")
    public String homePage(Model model) {

        Map<String, Long> counts = dashboardService.getDashboardCounts();

        model.addAttribute("totalPatients", counts.get("totalPatients"));
        model.addAttribute("todayAppointments", counts.get("todayAppointments"));
        model.addAttribute("availableDoctors", counts.get("availableDoctors"));
        System.out.println(counts);
//        System.out.println("");
//        System.out.println("");

        return "home";
    }
    
//    @GetMapping("/addPatients")
//    public String showForm(Model model) {
//        model.addAttribute("patient", new PatientDTO());
//        return "addPatients";
//    }
//
//    @PostMapping("/savePatients")
//    public String savePatient(@ModelAttribute("patient") PatientDTO dto,
//            RedirectAttributes redirectAttributes) {
//
//        service.savePatient(dto);
//
//        redirectAttributes.addFlashAttribute("successMsg", "Patient added successfully!");
//
//        return "redirect:/addPatients";
//    }
//
//    @GetMapping("/patients")
//    public String getAllPatients(Model model) {
//        model.addAttribute("patients", service.getAllPatients());
//        return "patients";
//    }
}
