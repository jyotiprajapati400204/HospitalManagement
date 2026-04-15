/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.example.hospital.service;

import com.example.hospital.entity.PatientsManagement;
import com.example.hospital.repository.PatientsRepository;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

/**
 *
 * @author Jyoti.Prajapati
 */
@Service
public class PatientsService {

    @Autowired
    private PatientsRepository patientsRepo;

    public PatientsManagement save(PatientsManagement patient) {
        return patientsRepo.save(patient);
    }

    public List<PatientsManagement> getAll() {
        return patientsRepo.findAll();
    }

    public List<PatientsManagement> searchByName(String name) {
        return patientsRepo.findByNameContainingIgnoreCase(name);
    }

    public PatientsManagement getById(Long id) {
        return patientsRepo.findById(id).orElse(null);
    }

    public void delete(Long id) {
        patientsRepo.deleteById(id);
    }

}
