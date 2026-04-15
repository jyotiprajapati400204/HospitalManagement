/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.example.hospital.repository;

import com.example.hospital.entity.Doctors;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 *
 * @author Jyoti.Prajapati
 */
@Repository
public interface DoctorsRepository extends JpaRepository<Doctors, Long> {

    List<Doctors> findByNameContaining(String keyword);

}
