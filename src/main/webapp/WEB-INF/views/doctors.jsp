<%--<%@ page contentType="text/html;charset=UTF-8" %>--%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<%@include file="header.jsp"%>
<html>
    
<!--    <head>-->
<!--        <title>Doctors Management</title>-->

            <script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
        <script src="https://cdn.datatables.net/1.13.6/js/dataTables.bootstrap5.min.js"></script>

        <style>
            body { min-height: 100vh; display: flex; flex-direction: column; }
            .header { background-color: #0d6efd; color: white; padding: 10px 20px; }
            .main-body { display: flex; flex-grow: 1; }
            .sidebar { width: 200px; background-color: #0d6efd; color: white; }
            .sidebar a { display: block; color: white; padding: 10px 15px; text-decoration: none; }
            .sidebar a:hover { background-color: #084298; }
            table thead { background-color: #0d6efd; color: white; }
            .content { flex-grow: 1; padding: 20px; }
             .dataTables_wrapper .dataTables_filter input {
                margin-left: 0.5em;
            }
        </style>
<!--    </head>-->

    <body>
<!--
        <div class="header d-flex justify-content-between align-items-center">
            <h3 class="mb-0">Hospital Admin Dashboard</h3>
            <span>Welcome, Admin</span>
        </div>-->

        <div class="main-body">
            

            <div class="sidebar">
                <h4 class="p-3">Menu</h4>
                  <h3>Menu</h3>
                <a href="/home">Home</a>
                <a href="/patients">Patients</a>
                <a href="/doctors">Doctors</a>
                <a href="/appointments/book">Book Appointment</a>
                <a href="/appointments">View Appointments</a>
            </div>

            <div class="content container-fluid">
                <h2>Doctors Management</h2>

                <!-- Search -->
                <form method="get" action="/doctors" class="mb-3 row g-2">
                    <div class="col-auto">
                        <input type="text" name="keyword" placeholder="Search by name..." class="form-control">
                    </div>
                    <div class="col-auto">
                        <button class="btn btn-primary">Search</button>
                    </div>
                </form>

                <!-- Add Doctor Button -->
                <button class="btn btn-success mb-3" data-bs-toggle="modal" data-bs-target="#addDoctorModal">
                    Add Doctor
                </button>

                <!-- Table -->
                <table id="doctorsTable" class="table table-bordered table-striped">
                    <thead>
                        <tr>
<!--                            <th>ID</th>-->
                            <th>Name</th>
                            <th>Email</th>
                            <th>Experience</th>
                            <th>Phone</th>
                            <th>Specialization</th>
                            <th>Fee</th>
                            <th>Actions</th>
                        </tr>
                    </thead>

                    <tbody>
                        <c:forEach var="doc" items="${doctors}">
                            <tr>
<!--                                <td>${doc.id}</td>-->
                                <td>${doc.name}</td>
                                <td>${doc.email}</td>
                                <td>${doc.experience}</td>
                                <td>${doc.phone}</td>
                                <td>${doc.specialization}</td>
                                <td>${doc.consultationFee}</td>
                                <td>

                                    <!-- EDIT -->
                                    <button class="btn btn-warning btn-sm"
                                            data-bs-toggle="modal"
                                            data-bs-target="#editDoctorModal${doc.id}">
                                        Edit
                                    </button>

                                    <!-- DELETE FIXED -->
                                    <a href="/doctors/delete/${doc.id}"
                                       class="btn btn-danger btn-sm"
                                       onclick="return confirm('Are you sure to delete?')">
                                        Delete
                                    </a>

                                </td>
                            </tr>

                            <!-- EDIT MODAL -->
                        <div class="modal fade" id="editDoctorModal${doc.id}">
                            <div class="modal-dialog">
                                <div class="modal-content">

                                    <!-- FIXED URL -->
                                    <form action="/doctors/update" method="post">

                                        <div class="modal-header">
                                            <h5>Edit Doctor</h5>
                                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                        </div>

                                        <div class="modal-body">
                                            <input type="hidden" name="id" value="${doc.id}">
                                            <input class="form-control mb-2" name="name" value="${doc.name}">
                                            <input class="form-control mb-2" name="email" value="${doc.email}">
                                            <input class="form-control mb-2" name="experience" value="${doc.experience}">
                                            <input class="form-control mb-2" name="phone" value="${doc.phone}">
                                            <input class="form-control mb-2" name="specialization" value="${doc.specialization}">
                                            <input class="form-control mb-2" name="consultationFee" value="${doc.consultationFee}">
                                        </div>

                                        <div class="modal-footer">
                                            <button class="btn btn-warning">Update</button>
                                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                                        </div>

                                    </form>

                                </div>
                            </div>
                        </div>

                    </c:forEach>
                    </tbody>
                </table>

            </div>
        </div>

        <!-- ADD MODAL -->
        <div class="modal fade" id="addDoctorModal">
            <div class="modal-dialog">
                <div class="modal-content">

                    <!-- FIXED URL -->
                    <form action="/doctors/save" method="post">

                        <div class="modal-header">
                            <h5>Add Doctor</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                        </div>

                        <div class="modal-body">
                            <input class="form-control mb-2" name="name" placeholder="Name">
                            <input class="form-control mb-2" name="email" placeholder="Email">
                            <input class="form-control mb-2" name="experience" placeholder="Experience">
                            <input class="form-control mb-2" name="phone" placeholder="Phone">
                            <select class="form-control mb-2" name="specialization" required>
                                <option value="">Select Specialization</option>
                                <option>General Physician</option>
                                <option>Cardiologist</option>
                                <option>Dermatologist</option>
                                <option>Neurologist</option>
                                <option>Orthopedic</option>
                                <option>Pediatrician</option>
                                <option>Gynecologist</option>
                                <option>Psychiatrist</option>
                                <option>ENT Specialist</option>
                                <option>Ophthalmologist</option>
                            </select>
                            <input class="form-control mb-2" name="consultationFee" placeholder="Fee">
                        </div>

                        <div class="modal-footer">
                            <button class="btn btn-success">Add</button>
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        </div>

                    </form>

                </div>
            </div>
        </div>

        <script>
            $(document).ready(function () {
                $('#doctorsTable').DataTable();
            });
        </script>

    </body>
</html>