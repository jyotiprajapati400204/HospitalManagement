
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!-- DataTables CSS -->
<link rel="stylesheet" 
      href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">

<!-- jQuery -->
<script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>

<!-- DataTables JS -->
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>

<!DOCTYPE html>
<html>
<head>
    <title>Home</title>
          <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

        <!-- Datatables -->
        <link href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css" rel="stylesheet">
        <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
        <script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
        <script src="https://cdn.datatables.net/1.13.6/js/dataTables.bootstrap5.min.js"></script>

    <style>
/*        .dashboard-title {
            font-size: 28px;
            font-weight: bold;
            color: #0d47a1;
            margin-bottom: 30px;
            text-align: center;
        }

        .dashboard-cards {
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
        }

        .dash-card {
            min-width: 220px;
            background: #ffffff;
            padding: 20px;
            border-radius: 12px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        .count {
            font-size: 30px;
            font-weight: bold;
            color: #1976d2;
        }
         
            body {
                margin: 0;
                font-family: Arial, sans-serif;
                margin: 0;
                font-family: Arial, sans-serif;
                background: #f1f8ff;
            }*/

            /* HEADER */
            .header {
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 60px;

                background: #1976d2;
                color: white;

                display: flex;
                align-items: center;
                justify-content: space-between;

                padding: 0 20px;
                box-sizing: border-box;

                z-index: 1000;
            }

            /* Header sections */
            .header .left {
                font-weight: bold;
            }

            .header .center {
                position: absolute;
                left: 50%;
                transform: translateX(-50%);
                font-size: 20px;
                font-weight: bold;
            }

            .header .right {
                display: flex;
                align-items: center;
            }

            /* Logout button */
            .logout-btn {
                padding: 6px 12px;
                background: #ef5350;
                border: none;
                color: white;
                border-radius: 5px;
                cursor: pointer;
            }

            .logout-btn:hover {
                background: #d32f2f;
            }

            /* LAYOUT */
            .layout {
                /*padding: 20px;*/
                text-align: left;
                display: flex;
                margin-top: 60px; 
            }

            /* SIDEBAR */
/*            .sidebar {
                width: 220px;
                height: calc(100vh - 60px);
                background: #1565c0;

                position: fixed;
                top: 60px;
                left: 0;

                padding: 20px;
                box-sizing: border-box;
            }

            .sidebar a {
                display: block;
                color: white;
                text-decoration: none;

                padding: 12px;
                margin: 10px 0;

                border-radius: 8px;
                transition: 0.3s;
            }

            .sidebar a:hover {
                background: rgba(255,255,255,0.2);
            }
*/


            .header .center {
                font-size: 20px;
                font-weight: bold;
            }


            .header .right {
                position: absolute;
                right: 20px;

                display: flex;
                align-items: center;
                gap: 15px; 
            }


            .welcome {
                font-size: 14px;
            }

            .admin {
                font-weight: bold;
            }

            .logout-btn {
                padding: 6px 12px;
                background: #ef5350;
                border: none;
                color: white;
                border-radius: 5px;
                cursor: pointer;
            }

            .logout-btn:hover {
                background: #d32f2f;
            }

/*            .dashboard-cards {
                display: flex;
                justify-content: center;
                gap: 20px;
                flex-wrap: wrap;
            }


            .dash-card {
                flex: 1;
                min-width: 220px;

                background:#ffffff;
                padding: 22px;
                border-radius: 14px;

                box-shadow: 0 10px 25px rgba(0,0,0,0.08);
                border: 8px solid #e0e0e0;

                transition: all 0.3s ease;
                text-align: center;
            }


            .dash-card:hover {
                transform: translateY(-5px);
            }


            .count {
                font-size: 32px;
                font-weight: bold;
                color: #1976d2;
            }

            .main-content {
                margin-left: 220px;
                width: calc(100% - 220px);
                min-height: calc(100vh - 60px);

                display: flex;
                flex-direction: column;
                align-items: center;  

                padding-top: 40px;     
                text-align: center;
            }


            .dashboard-title {
                font-size: 32px;
                font-weight: bold;

                background: #f1f8ff;   
                color: #0d47a1;

                padding: 12px 40px;
                border-radius: 12px;

                border: 1px solid #90caf9;

                box-shadow: 0 4px 10px rgba(0,0,0,0.08);

                margin-bottom: 30px;
            }
             Cards container 
            .dashboard-cards {
                display: flex;
                justify-content: center;
                gap: 20px;
                flex-wrap: wrap;
            }
      */
    </style>
</head>

<body>

      <!-- Header -->
        <div class="header">

            <div class="center">🏥 Hospital Management System</div>

            <div class="right">
                <span class="welcome">Welcome, Admin</span>

                <form action="/login" method="get">
                    <button class="logout-btn">Logout</button>
                </form>
            </div>

        </div>
<!--
</body>
</html>-->