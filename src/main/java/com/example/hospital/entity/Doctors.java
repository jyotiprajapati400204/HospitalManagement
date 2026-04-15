/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.example.hospital.entity;

import java.io.Serializable;
import java.util.Collection;
import javax.persistence.Basic;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
//import javax.persistence.NamedQueries;
//import javax.persistence.NamedQuery;
import javax.persistence.OneToMany;
import javax.persistence.Table;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;
import javax.xml.bind.annotation.XmlRootElement;
import javax.xml.bind.annotation.XmlTransient;

/**
 *
 * @author Jyoti.Prajapati
 */
@Entity
@Table(name = "doctors")
@XmlRootElement
//@NamedQueries({
//    @NamedQuery(name = "Doctors_1.findAll", query = "SELECT d FROM Doctors_1 d"),
//    @NamedQuery(name = "Doctors_1.findById", query = "SELECT d FROM Doctors_1 d WHERE d.id = :id"),
//    @NamedQuery(name = "Doctors_1.findByEmail", query = "SELECT d FROM Doctors_1 d WHERE d.email = :email"),
//    @NamedQuery(name = "Doctors_1.findByExperience", query = "SELECT d FROM Doctors_1 d WHERE d.experience = :experience"),
//    @NamedQuery(name = "Doctors_1.findByName", query = "SELECT d FROM Doctors_1 d WHERE d.name = :name"),
//    @NamedQuery(name = "Doctors_1.findByPhone", query = "SELECT d FROM Doctors_1 d WHERE d.phone = :phone"),
//    @NamedQuery(name = "Doctors_1.findBySpecialization", query = "SELECT d FROM Doctors_1 d WHERE d.specialization = :specialization")})
public class Doctors implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "id")
    private Long id;
    // @Pattern(regexp="[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\\.[a-z0-9!#$%&'*+/=?^_`{|}~-]+)*@(?:[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?", message="Invalid email")//if the field contains email address consider using this annotation to enforce field validation
    @Size(max = 255)
    @Column(name = "email")
    private String email;
    @Basic(optional = false)
    @NotNull
    @Column(name = "experience")
    private int experience;
    @Size(max = 255)
    @Column(name = "name")
    private String name;
    // @Pattern(regexp="^\\(?(\\d{3})\\)?[- ]?(\\d{3})[- ]?(\\d{4})$", message="Invalid phone/fax format, should be as xxx-xxx-xxxx")//if the field contains phone or fax number consider using this annotation to enforce field validation
    @Size(max = 255)
    @Column(name = "phone")
    private String phone;
    @Size(max = 255)
    @Column(name = "specialization")
    private String specialization;
    @OneToMany(mappedBy = "doctorId")
    private Collection<PatientsManagement> patientsManagementCollection;
     private double consultationFee;

    public Doctors() {
    }

    public Doctors(Long id) {
        this.id = id;
    }

    public Doctors(Long id, int experience) {
        this.id = id;
        this.experience = experience;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public int getExperience() {
        return experience;
    }

    public void setExperience(int experience) {
        this.experience = experience;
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

    public String getSpecialization() {
        return specialization;
        
    }

    public double getConsultationFee() {
        return consultationFee;
    }

    public void setConsultationFee(double consultationFee) {
        this.consultationFee = consultationFee;
    }

    public void setSpecialization(String specialization) {
        this.specialization = specialization;
    }

    @XmlTransient
    public Collection<PatientsManagement> getPatientsManagementCollection() {
        return patientsManagementCollection;
    }

    public void setPatientsManagementCollection(Collection<PatientsManagement> patientsManagementCollection) {
        this.patientsManagementCollection = patientsManagementCollection;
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
        if (!(object instanceof Doctors)) {
            return false;
        }
        Doctors other = (Doctors) object;
        if ((this.id == null && other.id != null) || (this.id != null && !this.id.equals(other.id))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.example.hospital.Entity.Doctors_1[ id=" + id + " ]";
    }
    
}
