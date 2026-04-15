<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<%@include file="header.jsp"%>
<html>
    <head>
        <title>Book Appointment</title>

        <style>
            body {
                margin: 0;
                font-family: Arial;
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

            /* Header */
            .top-header {
                background: #1976d2;
                color: white;
                padding: 15px 0;
                text-align: center;
            }

            .top-header h2 {
                margin: 0;
            }

            /* Main Content */
            .main-content {
                flex: 1;
                background: #f4f6f9;
                padding: 30px;
            }

            /* Form Card */
            .form-container {
                background: white;
                padding: 30px;
                border-radius: 12px;
                box-shadow: 0 8px 20px rgba(0,0,0,0.1);
                max-width: 700px;
                margin: auto;
            }

            /* Row Layout */
            .form-row {
                display: flex;
                gap: 20px;
                margin-bottom: 15px;
            }

            .form-group {
                flex: 1;
            }

            label {
                display: block;
                font-weight: 600;
                margin-bottom: 5px;
            }

            input, select {
                width: 100%;
                padding: 10px;
                border-radius: 6px;
                border: 1px solid #ccc;
                transition: 0.3s;
            }

            input:focus, select:focus {
                border-color: #1976d2;
                outline: none;
                box-shadow: 0 0 5px rgba(25,118,210,0.3);
            }

            /* Button */
            button {
                width: 100%;
                padding: 12px;
                background: #1976d2;
                color: white;
                border: none;
                border-radius: 6px;
                font-size: 15px;
                cursor: pointer;
            }

            button:hover {
                background: #125ea8;
            }

            /* Messages */
            .success {
                color: green;
                text-align: center;
                margin-bottom: 10px;
            }

            .error {
                color: red;
                text-align: center;
                margin-bottom: 10px;
            }

        </style>
    </head>

    <body>

        <!-- ? HEADER 
        <div class="top-header">
            <h2>Book Appointment</h2>
        </div>-->

        <div class="layout">

            <!-- ? SIDEBAR -->
            <div class="sidebar">                    

                <h3>Menu</h3>

                <a href="/home">Home</a>
                <a href="/patients">Patients</a>
                <a href="/doctors">Doctors</a>
                <a href="/appointments/book">Book Appointment</a>
                <a href="/appointments/list">View Appointments</a>


                <!--        <a href="/appointments/addPatients">Add Patients</a>-->

            </div>

            <!-- ? MAIN CONTENT -->
            <div class="main-content">

                <div class="form-container">

                    <p class="success">${success}</p>
                    <p class="error">${error}</p>

                    <form action="/appointments/book" method="post">

                        <!-- Row 1 -->
                        <div class="form-row">
                            <div class="form-group">
                                <label>Patient</label>
                                <select name="patientId" required>
                                    <option value="" disabled selected>Select Patient</option>
                                    <c:forEach var="p" items="${patients}">
                                        <option value="${p.id}">${p.name}</option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="form-group">
                                <label>Doctor</label>
                                <select name="doctorId" required>
                                    <option value="" disabled selected>Select Doctor</option>
                                    <c:forEach var="doc" items="${doctors}">
                                        <option value="${doc.id}">${doc.name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>

                        <!-- Row 2 -->
                        <div class="form-row">
                            <div class="form-group">
                                <label>Date</label>
                                <input type="date" name="date" required>
                            </div>

                            <div class="form-group">
                                <label>Time</label>
                                <input type="time" name="time" required>
                            </div>
                        </div>

                        <button type="submit">Book Appointment</button>

                    </form>

                </div>

            </div>

        </div>

    </body>
</html>