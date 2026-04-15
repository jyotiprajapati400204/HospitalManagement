/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.example.hospital.service;

import com.example.hospital.repository.AppointmentRepository;
import com.example.hospital.repository.PatientRepository;
import com.example.hospital.repository.UserRepo;
import java.util.HashMap;
import java.util.Map;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

/**
 *
 * @author Jyoti.Prajapati
 */
@Service
public class DashboardService {

    @Autowired
    private PatientRepository patientRepo;

    @Autowired
    private AppointmentRepository appointmentRepo;

    @Autowired
    private UserRepo userRepo;

    public Map<String, Long> getDashboardCounts() {

        Map<String, Long> data = new HashMap<>();

        long patients = patientRepo.count();
        long appointments = appointmentRepo.countTodayAppointments();
        long doctors = userRepo.countByRole("Doctor");
//
//        System.out.println("Patients: " + patients);
//        System.out.println("Appointments: " + appointments);
//        System.out.println("Doctors: " + doctors);

        data.put("totalPatients", patients);
        data.put("todayAppointments", appointments);
        data.put("availableDoctors", doctors);

        return data;
    }
}
