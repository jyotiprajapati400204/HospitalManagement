/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.example.hospital.service;

import com.example.hospital.entity.Doctors;
import com.example.hospital.repository.DoctorsRepository;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

/**
 *
 * @author Jyoti.Prajapati
 */
@Service
public class DoctorsService {

    @Autowired
    private DoctorsRepository doctorRepository;

    public Doctors save(Doctors doctor) {
        return doctorRepository.save(doctor);
    }

    public List<Doctors> getAll() {
        return doctorRepository.findAll();
    }

    public Doctors getById(Long id) {
        return doctorRepository.findById(id).orElse(null);
    }

    public void delete(Long id) {
        doctorRepository.deleteById(id);
    }

    public List<Doctors> searchByName(String keyword) {
        return doctorRepository.findByNameContaining(keyword);
    }

}
