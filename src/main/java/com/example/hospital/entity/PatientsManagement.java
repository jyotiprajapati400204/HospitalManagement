/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.example.hospital.entity;

import java.io.Serializable;
import javax.persistence.Basic;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.Table;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;
import javax.xml.bind.annotation.XmlRootElement;

/**
 *
 * @author Jyoti.Prajapati
 */
@Entity
@Table(name = "patients_management")
@XmlRootElement
//@NamedQueries({
//    @NamedQuery(name = "PatientsManagement_1.findAll", query = "SELECT p FROM PatientsManagement_1 p"),
//    @NamedQuery(name = "PatientsManagement_1.findById", query = "SELECT p FROM PatientsManagement_1 p WHERE p.id = :id"),
//    @NamedQuery(name = "PatientsManagement_1.findByAge", query = "SELECT p FROM PatientsManagement_1 p WHERE p.age = :age"),
//    @NamedQuery(name = "PatientsManagement_1.findByGender", query = "SELECT p FROM PatientsManagement_1 p WHERE p.gender = :gender"),
//    @NamedQuery(name = "PatientsManagement_1.findByName", query = "SELECT p FROM PatientsManagement_1 p WHERE p.name = :name"),
//    @NamedQuery(name = "PatientsManagement_1.findByPhone", query = "SELECT p FROM PatientsManagement_1 p WHERE p.phone = :phone")})
public class PatientsManagement implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "id")
    private Long id;
    @Basic(optional = false)
    @NotNull
    @Column(name = "age")
    private int age;
    @Size(max = 255)
    @Column(name = "gender")
    private String gender;
    @Size(max = 255)
    @Column(name = "name")
    private String name;
    // @Pattern(regexp="^\\(?(\\d{3})\\)?[- ]?(\\d{3})[- ]?(\\d{4})$", message="Invalid phone/fax format, should be as xxx-xxx-xxxx")//if the field contains phone or fax number consider using this annotation to enforce field validation
    @Size(max = 255)
    @Column(name = "phone")
    private String phone;
    @JoinColumn(name = "doctor_id", referencedColumnName = "id")
    @ManyToOne
    private Doctors doctorId;
    private String disease;

    public PatientsManagement() {
        
    }

    public String getDisease() {
        return disease;
    }

    public void setDisease(String disease) {
        this.disease = disease;
    }

    public PatientsManagement(Long id) {
        this.id = id;
    }

    public PatientsManagement(Long id, int age) {
        this.id = id;
        this.age = age;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public Doctors getDoctorId() {
        return doctorId;
    }

    public void setDoctorId(Doctors doctorId) {
        this.doctorId = doctorId;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (id != null ? id.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof PatientsManagement)) {
            return false;
        }
        PatientsManagement other = (PatientsManagement) object;
        if ((this.id == null && other.id != null) || (this.id != null && !this.id.equals(other.id))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.example.hospital.Entity.PatientsManagement_1[ id=" + id + " ]";
    }

}
