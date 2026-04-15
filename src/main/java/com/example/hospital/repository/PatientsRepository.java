/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.example.hospital.repository;

import com.example.hospital.entity.PatientsManagement;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

/**
 *
 * @author Jyoti.Prajapati
 */
//@Repository
public interface PatientsRepository extends JpaRepository<PatientsManagement, Long> {

    List<PatientsManagement> findByNameContainingIgnoreCase(String name);

}
