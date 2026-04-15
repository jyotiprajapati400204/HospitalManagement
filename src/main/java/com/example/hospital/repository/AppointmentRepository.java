/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.example.hospital.repository;

import com.example.hospital.entity.Appointment;
import java.sql.Time;
import java.util.Date;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

/**
 *
 * @author Jyoti.Prajapati
 */
@Repository
public interface AppointmentRepository extends JpaRepository<Appointment, Long> {

    List<Appointment> findByDoctorId(Long doctorId);

    List<Appointment> findByPatientId(Integer patientId);

    boolean existsByDoctorIdAndDateAndTime(Long doctorId, Date date, Time time);

//    Page<Appointment> findAll(Pageable pageable);

    List<Appointment> findByDoctorIdAndDateAndStatus(Long doctorId, Date date, String status);

    List<Appointment> findByDoctorIdAndDate(Long doctorId, Date date);

    @Query(value = "SELECT COUNT(*) FROM appointments WHERE DATE(date) >= CURDATE()", nativeQuery = true)
    long countTodayAppointments();

}
