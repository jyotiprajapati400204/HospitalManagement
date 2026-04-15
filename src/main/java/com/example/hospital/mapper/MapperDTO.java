/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.example.hospital.mapper;

import com.example.hospital.dto.AppointmentsDto;
import com.example.hospital.entity.Appointment;

/**
 *
 * @author Jyoti.Prajapati
 */
public class MapperDTO {

    public static AppointmentsDto toDTO(Appointment appointment) {
        AppointmentsDto dto = new AppointmentsDto();

        dto.setId(appointment.getId());
        dto.setDate(appointment.getDate());
        dto.setTime(appointment.getTime());
        dto.setStatus(appointment.getStatus());
        dto.setDoctorName(appointment.getDoctorName());
        dto.setPatientName(appointment.getPatientName());
        return dto;

    }
}
