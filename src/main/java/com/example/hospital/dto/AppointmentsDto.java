/*
     * To change this license header, choose License Headers in Project Properties.
     * To change this template file, choose Tools | Templates
     * and open the template in the editor.
 */
package com.example.hospital.dto;

import java.sql.Time;
import java.util.Date;
import javax.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 *
 * @author Jyoti.Prajapati
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
public class AppointmentsDto {

    private Long id;

    @NotNull
    private Long patientId;

    @NotNull
    private Long doctorId;

    @NotNull
    private Date date;

    @NotNull
    private Time time;

    @NotNull
    private String status;
    private String doctorName;
    private String patientName;
    
}
