/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.example.hospital.repository;

import com.example.hospital.entity.User;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

/**
 *
 * @author Jyoti.Prajapati
 */
@Repository
public interface UserRepo extends JpaRepository<User, Long> {

    Optional<User> findByEmail(String email);

    @Query(value = "select * from users where role=:role", nativeQuery = true)
    List<User> findByRole(String role);

    long countByRole(String role);

    @Query(value = "SELECT COUNT(*) FROM users WHERE role = 'DOCTOR'", nativeQuery = true)
    long countAvailableDoctors();

}
