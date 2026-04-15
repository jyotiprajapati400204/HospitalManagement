<!DOCTYPE html>
<%@include file="header.jsp"%>
<html>
<head>
    <title>Add Patient</title>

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

        /* Form Container */
        .form-container {
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
            max-width: 600px;
            margin: auto;
        }

        /* Success Message */
        .success-msg {
            color: green;
            font-weight: bold;
            text-align: center;
            margin-bottom: 15px;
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

        /* Labels */
        .form-group label {
            display: block;
            font-weight: 600;
            margin-bottom: 5px;
            color: #333;
        }

        /* Inputs */
        .form-group input,
        .form-group select {
            width: 100%;
            padding: 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
            transition: 0.3s;
        }

        /* Focus Effect */
        .form-group input:focus,
        .form-group select:focus {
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
            transition: 0.3s;
        }

        button:hover {
            background: #125ea8;
        }

        /* Responsive */
        @media (max-width: 600px) {
            .form-row {
                flex-direction: column;
            }
        }

    </style>
</head>

<body>

<!--<div class="top-header">
    <h2>Add Patient</h2>
</div>-->

<div class="layout">

    <!-- ? SIDEBAR -->
    <div class="sidebar">
        <h3>Menu</h3>

        <a href="/list">View Appointments</a>
        <a href="/book">Book Appointment</a>
        <a href="/addPatients">Add Patients</a>
        <a href="/home">Home</a>
    </div>

    <!-- ? MAIN CONTENT -->
    <div class="main-content">

        <div class="form-container">

            <% if (request.getAttribute("successMsg") != null) { %>
                <p class="success-msg">
                    <%= request.getAttribute("successMsg") %>
                </p>
            <% } %>

            <form action="savePatients" method="post">  

                <!-- Row 1 -->
                <div class="form-row">
                    <div class="form-group">
                        <label>Name</label>
                        <input type="text" name="name" required>
                    </div>

                    <div class="form-group">
                        <label>Age</label>
                        <input type="number" name="age" required>
                    </div>
                </div>

                <!-- Row 2 -->
                <div class="form-row">
                    <div class="form-group">
                        <label>Gender</label>
                        <select name="gender" required>
                            <option value="">Select Gender</option>
                            <option>Male</option>
                            <option>Female</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Disease</label>
                        <input type="text" name="disease" required>
                    </div>
                </div>

                <button type="submit">Save Patient</button>

            </form>

        </div>

    </div>

</div>

</body>
</html>