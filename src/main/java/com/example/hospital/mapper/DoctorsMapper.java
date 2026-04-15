/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.example.hospital.mapper;

import com.example.hospital.dto.DoctorsDTO;
import com.example.hospital.entity.Doctors;

/**
 *
 * @author Jyoti.Prajapati
 */
public class DoctorsMapper {

    public static DoctorsDTO toDTO(Doctors doctor) {
        DoctorsDTO dto = new DoctorsDTO();
        dto.setId(doctor.getId());
        dto.setName(doctor.getName());
        dto.setSpecialization(doctor.getSpecialization());
        dto.setExperience(doctor.getExperience());
        dto.setConsultationFee(doctor.getConsultationFee());
        return dto;
    }

    public static Doctors toEntity(DoctorsDTO dto) {
        Doctors doctor = new Doctors();
        doctor.setId(dto.getId());
        doctor.setName(dto.getName());
        doctor.setSpecialization(dto.getSpecialization());
        doctor.setExperience(dto.getExperience());
        doctor.setConsultationFee(dto.getConsultationFee());
        return doctor;
    }
}
