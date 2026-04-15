/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.example.hospital.service;

import com.example.hospital.dto.PatientDTO;
import com.example.hospital.entity.Patients;
import com.example.hospital.repository.PatientRepository;
import java.util.ArrayList;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

/**
 *
 * @author Jyoti.Prajapati
 */
@Service
public class PatientService {

    @Autowired
    private PatientRepository repo;

    // SAVE
    public void savePatient(PatientDTO dto) {

        Patients p = new Patients();
        p.setName(dto.getName());
        p.setAge(dto.getAge());
        p.setGender(dto.getGender());
        p.setDisease(dto.getDisease());

        repo.save(p);
    }

    // GET ALL
    public List<PatientDTO> getAllPatients() {

        List<Patients> list = repo.findAll();
        List<PatientDTO> dtoList = new ArrayList<>();

        for (Patients p : list) {
            System.out.println("DB Patient ID: " + p.getId());
            PatientDTO dto = new PatientDTO();

            dto.setId(p.getId());
            dto.setName(p.getName());
            dto.setAge(p.getAge());
            dto.setGender(p.getGender());
            dto.setDisease(p.getDisease());

            dtoList.add(dto);
        }

        return dtoList;
    }

}
