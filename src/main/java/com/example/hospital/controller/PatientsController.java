package com.example.hospital.controller;

import com.example.hospital.entity.Doctors;
import com.example.hospital.entity.PatientsManagement;
import com.example.hospital.service.DoctorsService;
import com.example.hospital.service.PatientsService;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/patients")
public class PatientsController {

    @Autowired
    private PatientsService patientsService;
     @Autowired
    private DoctorsService doctorService;

    // List + Search + optional edit
  @GetMapping
    public String getPatients(@RequestParam(required = false) String keyword, Model model) {

        List<PatientsManagement> patients = 
            (keyword != null && !keyword.isEmpty()) 
                ? patientsService.searchByName(keyword) 
                : patientsService.getAll();

        List<Doctors> doctors = doctorService.getAll();

        model.addAttribute("patients", patients);
        model.addAttribute("doctors", doctors);

        return "patients"; // patients.jsp
    }
    // Save Patient
    @PostMapping("/save")
    public String savePatient(@ModelAttribute PatientsManagement patient) {
        patientsService.save(patient);
        return "redirect:/patients";
    }

    // Update Patient
    @PostMapping("/update")
    public String updatePatient(@ModelAttribute PatientsManagement patient) {
        patientsService.save(patient);
        return "redirect:/patients";
    }

    // Delete Patient
    @GetMapping("/delete/{id}")
    public String deletePatient(@PathVariable Long id) {
        patientsService.delete(id);
        return "redirect:/patients";
    }
}