/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.example.hospital.service;

import com.example.hospital.entity.User;
import com.example.hospital.repository.UserRepo;
import java.util.List;
import java.util.Optional;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

/**
 *
 * @author Jyoti.Prajapati
 */
@Service
@RequiredArgsConstructor
public class UserService {

    private UserRepo userrepository;

    public List<User> getAllUser() {
        return userrepository.findAll();

    }

    public Optional<User> getUserById(Long id) {
        return userrepository.findById(id);
    }

}
