package com.example.hospital.controller;

import com.example.hospital.entity.Doctors;
import com.example.hospital.service.DoctorsService;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/doctors")
public class DoctorsController {

    @Autowired
    private DoctorsService doctorService;

    // List + Search + optional edit
    @GetMapping
    public String getDoctors(@RequestParam(required = false) String keyword,
                             @RequestParam(required = false) Long editId,
                             Model model) {

        List<Doctors> doctors = (keyword != null && !keyword.isEmpty())
                ? doctorService.searchByName(keyword)
                : doctorService.getAll(); 
            

        model.addAttribute("doctors", doctors);

        // if editId is present → prefill form
        if (editId != null) {
            model.addAttribute("doctor", doctorService.getById(editId));
        } else {
            model.addAttribute("doctor", new Doctors());
        }

        return "doctors"; 
    }

    // Save Doctor
    @PostMapping("/save")
    public String saveDoctor(@ModelAttribute Doctors doctor) {
        doctorService.save(doctor);
        return "redirect:/doctors";
    }

    // Update Doctor
    @PostMapping("/update")
    public String updateDoctor(@ModelAttribute Doctors doctor) {
        doctorService.save(doctor);
        return "redirect:/doctors";
    }

    // Delete Doctor 
    @GetMapping("/delete/{id}")
    public String deleteDoctor(@PathVariable Long id) {
        doctorService.delete(id);
        return "redirect:/doctors";
    }
}