<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<%@include file="header.jsp"%>
<!--<html>-->
<!--    <head>
        <title>Appointments</title>

-->        <style>
    body {
        margin: 0;
        font-family: 'Segoe UI', sans-serif;
    }

    /* Layout */
    .layout {
        display: flex;
    }

    /* Sidebar */
    .sidebar {
        width: 220px;
        height: 100vh;
        background: #1976d2;
        color: white;
        padding: 20px;

    }

    .sidebar h3 {
        margin-bottom: 20px;
    }

    .sidebar a {
        display: block;
        color: white;
        text-decoration: none;
        padding: 10px;
        border-radius: 5px;
        margin-bottom: 10px;
    }

    .sidebar a:hover {
        background: #0d47a1;
    }

    /* Main Content */
    .main-content {
        flex: 1;
        background: #f4f6f9;
        padding: 20px;
    }

    /* Top Header */
    .top-header {
        width: 100%;
        background: #1976d2;
        color: white;
        padding: 15px 20px;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .top-header h2 {
        margin: 0;
        text-align: center;
    }

    /* Buttons */
    .btn {
        background: white;
        color: #1976d2;
        padding: 8px 14px;
        text-decoration: none;
        border-radius: 5px;
        margin-left: 10px;
        font-weight: bold;
    }

    .btn:hover {
        background: #e3f2fd;
    }

    /* Table */
    table {
        width: 100%;
        border-collapse: collapse;
        background: white;
        border-radius: 10px;
        overflow: hidden;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        margin-top: 20px;
    }

    th {
        background: #1976d2;
        color: white;
        padding: 12px;
    }

    td {
        padding: 10px;
        /*                text-align: center;*/
        border-bottom: 1px solid #eee;
    }

    tr:hover {
        background: #f1f7ff;
    }

    /* Pagination */
    .pagination {
        text-align: center;
        margin-top: 20px;
    }

    .pagination a {
        padding: 8px 14px;
        margin: 4px;
        background: #1976d2;
        color: white;
        text-decoration: none;
        border-radius: 5px;
    }

    .pagination a:hover {
        background: #0d47a1;
    }


</style><!--
</head>-->

<!--    <body>-->


<!--         🔵 HEADER 
        <div class="top-header">
            <h2>View Appointments Dashboard</h2>


        </div>-->

<div class="layout">

    <!-- 🔵 SIDEBAR -->
    <div class="sidebar">
        <h3>Menu</h3>
        <a href="/home">Home</a>
        <!--                <a href="/addPatients">Add Patients</a>-->
        <a href="/patients">Patients</a>
        <a href="/doctors">Doctors</a>
        <a href="/appointments/book">Book Appointment</a>
        <a href="/appointments/list">View Appointments</a>



    </div>

    <!-- ⚪ MAIN CONTENT -->
    <div class="main-content">


        <table id="appointmentTable">
            <thead>
                <tr>
                    <th>Doctor</th>
                    <th>Patient</th>
                    <th>Date</th>
                    <th>Time</th>
                    <th>Status</th>
                </tr>
            </thead>


            <c:if test="${empty appointments}">
                <tr>
                    <td colspan="5">No appointments found</td>
                </tr>
            </c:if>

            <c:forEach var="a" items="${appointments}">
                <tr>
                    <td>${a.doctorName}</td>
                    <td>${a.patientName}</td>
                    <td>${a.date}</td>
                    <td>${a.time}</td>
                    <td>${a.status}</td>
                </tr>
            </c:forEach>
        </table>

        <!-- Pagination -->
        <!--                <div class="pagination">
                            <a href="/appointments/list?page=0">1</a>
                            <a href="/appointments/list?page=1">2</a>
                            <a href="/appointments/list?page=2">3</a>
                        </div>-->

    </div>

</div>

<script>
    $(document).ready(function () {
        $('#appointmentTable').DataTable({
            "pageLength": 10,
            "lengthMenu": [10, 25, 50, 100],
            "ordering": true,
            "searching": true,
            "paging": true,
            "info": true
        });
    });
</script>

</body>
</html>