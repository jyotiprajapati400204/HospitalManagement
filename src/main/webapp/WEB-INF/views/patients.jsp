<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<%@include file="header.jsp"%>

<head>
    <title>Patients Management</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.datatables.net/1.13.5/css/dataTables.bootstrap5.min.css" rel="stylesheet">

    <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.5/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.5/js/dataTables.bootstrap5.min.js"></script>

    <style>
        body { min-height: 100vh; display: flex; flex-direction: column; background:#f0f8ff; }
        .sidebar { min-width:180px; max-width:180px; background:#0d6efd; color:white; min-height:100vh; }
        .sidebar a { color:white; display:block; padding:10px; text-decoration:none; }
        .sidebar a:hover { background:#0b5ed7; }
        .content { flex:1; padding:20px; }
    </style>
</head>

<body>

<div class="d-flex">

    <!-- Sidebar -->
    <div class="sidebar">
        <h5 class="p-3">Menu</h5>
        <a href="/home">Home</a>
        <a href="/doctors">Doctors</a>
        <a href="/patients">Patients</a>
        <a href="/appointments/book">Book Appointment</a>
        <a href="/appointments">View Appointments</a>
    </div>

    <!-- Content -->
    <div class="content">

        <h2 class="text-primary mb-3">Patients Management</h2>
            <!-- Search -->
                <form method="get" action="/patients" class="mb-3 row g-2">
                    <div class="col-auto">
                        <input type="text" name="keyword" placeholder="Search by name..." class="form-control">
                    </div>
                    <div class="col-auto">
                        <button class="btn btn-primary">Search</button>
                    </div>
                </form>

        <!-- Add Button -->
        <button class="btn btn-primary mb-3" data-bs-toggle="modal" data-bs-target="#addPatientModal">
            Add Patient
        </button>

        <!-- TABLE -->
        <table id="patientsTable" class="table table-bordered table-striped">
            <thead class="table-primary">
            <tr>
<!--                <th>ID</th>-->
                <th>Name</th>
                <th>Age</th>
                <th>Gender</th>
                <th>Phone</th>
                <th>Disease</th>
                <th>Doctor</th>
                <th>Actions</th>
            </tr>
            </thead>

            <tbody>
            <c:forEach var="pat" items="${patients}">
                <tr>
<!--                    <td>${pat.id}</td>-->
                    <td>${pat.name}</td>
                    <td>${pat.age}</td>
                    <td>${pat.gender}</td>
                    <td>${pat.phone}</td>
                    <td>${pat.disease}</td>
                    <td>${pat.doctorId.name}</td>

                    <td>
                        <!-- EDIT -->
                        <button class="btn btn-warning btn-sm"
                                data-bs-toggle="modal"
                                data-bs-target="#editPatientModal${pat.id}">
                            Edit
                        </button>

                        <!-- DELETE -->
                        <a href="/patients/delete/${pat.id}"
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('Delete this patient?')">
                            Delete
                        </a>
                    </td>
                </tr>

                <!-- EDIT MODAL -->
                <div class="modal fade" id="editPatientModal${pat.id}" tabindex="-1">
                    <div class="modal-dialog">
                        <div class="modal-content">

                            <form method="post" action="/patients/update">

                                <div class="modal-header">
                                    <h5>Edit Patient</h5>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                </div>

                                <div class="modal-body">

                                    <input type="hidden" name="id" value="${pat.id}"/>

                                    <input type="text" name="name" value="${pat.name}" class="form-control mb-2"/>

                                    <input type="number" name="age" value="${pat.age}" class="form-control mb-2"/>

                                    <select name="gender" class="form-control mb-2">
                                        <option value="Male" ${pat.gender=='Male'?'selected':''}>Male</option>
                                        <option value="Female" ${pat.gender=='Female'?'selected':''}>Female</option>
                                        <option value="Other" ${pat.gender=='Other'?'selected':''}>Other</option>
                                    </select>

                                    <input type="text" name="phone" value="${pat.phone}" class="form-control mb-2"/>

                                    <select name="disease" class="form-control mb-2">
                                        <option value="Fever" ${pat.disease=='Fever'?'selected':''}>Fever</option>
                                        <option value="Diabetes" ${pat.disease=='Diabetes'?'selected':''}>Diabetes</option>
                                        <option value="BP" ${pat.disease=='BP'?'selected':''}>BP</option>
                                        <option value="Cold" ${pat.disease=='Cold'?'selected':''}>Cold</option>
                                    </select>

                                </div>

                                <div class="modal-footer">
                                    <button class="btn btn-success">Update</button>
                                </div>

                            </form>

                        </div>
                    </div>
                </div>

            </c:forEach>
            </tbody>
        </table>

        <!-- ADD MODAL -->
        <div class="modal fade" id="addPatientModal" tabindex="-1">
            <div class="modal-dialog">
                <div class="modal-content">

                    <form method="post" action="/patients/save">

                        <div class="modal-header">
                            <h5>Add Patient</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                        </div>

                        <div class="modal-body">

                            <input type="text" name="name" class="form-control mb-2" placeholder="Name" required/>

                            <input type="number" name="age" class="form-control mb-2" placeholder="Age" required/>

                            <select name="gender" class="form-control mb-2" required>
                                <option>Male</option>
                                <option>Female</option>
                                <option>Other</option>
                            </select>

                            <input type="text" name="phone" class="form-control mb-2" placeholder="Phone"/>

                            <select name="disease" class="form-control mb-2">
                                <option value="Fever">Fever</option>
                                <option value="Diabetes">Diabetes</option>
                                <option value="BP">BP</option>
                                <option value="Cold">Cold</option>
                            </select>

                            <select name="doctorId.id" class="form-control mb-2">
                                <c:forEach var="doc" items="${doctors}">
                                    <option value="${doc.id}">${doc.name}</option>
                                </c:forEach>
                            </select>

                        </div>

                        <div class="modal-footer">
                            <button class="btn btn-success">Save</button>
                        </div>

                    </form>

                </div>
            </div>
        </div>

    </div>
</div>

<script>
    $(document).ready(function () {
        $('#patientsTable').DataTable();
    });
</script>

</body>
</html>