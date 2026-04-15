/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.example.hospital.controller;
import com.example.hospital.dto.AppointmentsDto;
import com.example.hospital.entity.Doctors;
import com.example.hospital.entity.PatientsManagement;
import com.example.hospital.repository.DoctorsRepository;
import com.example.hospital.repository.UserRepo;
import com.example.hospital.service.AppointmentSerivce;
import com.example.hospital.service.DashboardService;
import com.example.hospital.service.PatientService;
import com.example.hospital.service.PatientsService;
import java.sql.Time;
import java.util.Date;
import java.util.List;
import javax.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;


/**
 *
 * @author Jyoti.Prajapati
 */
@Controller
@RequestMapping("/appointments")
public class AppointmentController {

    @Autowired
    private PatientsService patientsManagementService;

    @Autowired
    private PatientService service;
    @Autowired
    private UserRepo userRepo;
    @Autowired
    private DoctorsRepository doctorsRepository;
    @Autowired
    private AppointmentSerivce appointmentservice;
    @Autowired
    private DashboardService dashboardService;

    @GetMapping
//    @GetMapping("/appointments")
    public String viewAppointments(Model model) {

        List<AppointmentsDto> list = appointmentservice.getAllAppointments();

        model.addAttribute("appointments", list);

        return "appointments";
    }

//    @PostMapping("/login")
//    public String login(@RequestParam String username,
//            @RequestParam String password) {
//
//        if (username.equals("admin") && password.equals("admin")) {
//            return "home";
//        }
//
//        return "home";
//    }
//    @GetMapping("/home")
//    public String homePage(Model model) {
//
//        Map<String, Long> counts = dashboardService.getDashboardCounts();
//
//        model.addAttribute("totalPatients", counts.get("totalPatients"));
//        model.addAttribute("todayAppointments", counts.get("todayAppointments"));
//        model.addAttribute("availableDoctors", counts.get("availableDoctors"));
//        System.out.println(counts);
////        System.out.println("");
////        System.out.println("");
//
//        return "home";
//    }
    @GetMapping("/list")
    public String getAppointmentsPage(

            Model model) {

        List<AppointmentsDto> list = appointmentservice.getAppointmentslist();
        model.addAttribute("appointments", list);
        

        return "appointments";
    }

    @GetMapping("/book")
    public String showForms(Model model) {
        List<Doctors> doctorslist = doctorsRepository.findAll();
        List<PatientsManagement> patientslist = patientsManagementService.getAll();
        model.addAttribute("doctors", doctorslist);
        model.addAttribute("patients", patientslist);
        return "book-appointment";
    }

 @PostMapping("/book")
public String bookAppointment(
        @RequestParam(required = false) Long doctorId,
        @RequestParam(required = false) Long patientId,
        @RequestParam(required = false)
        @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) Date date,
        @RequestParam(required = false) String time,
        Model model) {
        
//     System.out.println("doc"+ doctorId);
//      System.out.println("pat" + patientId);
//      System.out.println("Date" + date);
//      System.out.println("time" + time);
//      

    if (doctorId == null || patientId == null || date == null || time == null || time.isEmpty()) {
        model.addAttribute("error", "All fields are required!");
    } else {
        try {
            Time sqlTime = Time.valueOf(time + ":00"); 

            boolean booked = appointmentservice.bookAppointment(doctorId, patientId, date, sqlTime);

            if (booked) {
                model.addAttribute("success", "Appointment Booked!");
            } else {
                model.addAttribute("error", "Slot already booked!");
            }

        } catch (IllegalArgumentException e) {
            model.addAttribute("error", "Invalid time format!");
        }
    }

    model.addAttribute("doctors", userRepo.findByRole("DOCTOR"));
    model.addAttribute("patients", service.getAllPatients());

    return "book-appointment";
    
}    @GetMapping("/{id:\\d+}")
    public AppointmentsDto getAppointmentById(@PathVariable Long id) {
        return appointmentservice.getAppointmentById(id);
    }

    @DeleteMapping("/{id}")
    public void deleteappointment(@PathVariable Long id) {
        appointmentservice.deleteAppointmentById(id);
    }

    @PostMapping
    public AppointmentsDto createAppointment(@Valid @RequestBody AppointmentsDto dto) {
        return appointmentservice.createAppointment(dto);
    }

    @PutMapping("/{id}")
    public AppointmentsDto updateAppointment(
            @PathVariable Long id,
            @RequestBody AppointmentsDto dto) {

        return appointmentservice.updateAppointment(id, dto);
    }
//
//    @GetMapping("/paged")
//    public List<AppointmentsDto> getPagedAppointments(
//            @RequestParam(defaultValue = "0") int page,
//            @RequestParam(defaultValue = "5") int size) {
//
//        return appointmentservice.getAppointmentslist();
//    }
//
//    @GetMapping("/filter")
//    public List<AppointmentsDto> filterAppointments(
//            @RequestParam(required = false) Long doctorId,
//            @RequestParam(required = false) String status,
//            @RequestParam(required = false) Date date
//    ) {
//        return appointmentservice.filterAppointments(doctorId, status, date);
//    }
//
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
