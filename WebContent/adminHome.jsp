<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>EduMap | Admin Home</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <!-- Latest Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Animate.css -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css">

    <style>
        :root {
            --primary-color: #4e73df;
            --secondary-color: #224abe;
            --dark-bg: #1a1c23;
            --light-bg: #f8f9fc;
            --card-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 120, 0.15);
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--light-bg);
            color: #333;
        }

        /* Navbar Styling */
        .navbar {
            background: #ffffff !important;
            box-shadow: 0 2px 15px rgba(0,0,0,0.1);
            padding: 0.8rem 0;
        }
        .navbar-brand img { height: 40px; }
        .nav-link {
            font-weight: 600;
            color: #555 !important;
            margin: 0 10px;
            transition: 0.3s;
        }
        .nav-link:hover, .nav-link.active {
            color: var(--primary-color) !important;
        }

        /* Hero Section */
        .admin-hero {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            padding: 80px 0;
            color: white;
            border-radius: 0 0 50px 50px;
            margin-bottom: -50px;
        }
        .hero-img {
            max-width: 100%;
            filter: drop-shadow(10px 10px 20px rgba(0,0,0,0.2));
        }

        /* Dashboard Cards */
        .dashboard-card {
            background: white;
            border: none;
            border-radius: 15px;
            transition: all 0.3s ease;
            box-shadow: var(--card-shadow);
            overflow: hidden;
            height: 100%;
            text-decoration: none !important;
            display: block;
        }
        .dashboard-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 1rem 3rem rgba(0,0,0,0.175);
        }
        .icon-circle {
            height: 80px;
            width: 80px;
            background-color: var(--light-bg);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            color: var(--primary-color);
            font-size: 30px;
            transition: 0.3s;
        }
        .dashboard-card:hover .icon-circle {
            background-color: var(--primary-color);
            color: white;
        }

        /* Footer Styling */
        footer {
            background: var(--dark-bg);
            color: #999;
            padding: 40px 0;
            margin-top: 100px;
        }
        footer a { color: #fff; text-decoration: none; }
        footer a:hover { color: var(--primary-color); }
        .footer-line { border-top: 1px solid #333; margin-top: 20px; padding-top: 20px; }
    </style>
</head>
<body>

<%
    if(request.getParameter("login")!=null) {
        out.println("<script>alert('Login Successful... Welcome Admin!');</script>");
    }
    if(request.getParameter("add")!=null) {
        out.println("<script>alert('New Member Added Successfully!');</script>");
    }
%>

    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg sticky-top">
        <div class="container">
            <a class="navbar-brand" href="adminHome.jsp">
                <img src="images/BLogo.png" height="60" alt="Logo">
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto align-items-center">
                    <li class="nav-item"><a class="nav-link active" href="adminHome.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="AdminDashboard.jsp">Add NewsWorldWide</a></li>
                    <li class="nav-item"><a class="nav-link" href="Customers.jsp">Customers</a></li>
                    <li class="nav-item ms-lg-3">
                        <a href="index.jsp?logout" class="btn btn-outline-danger btn-sm rounded-pill px-4">Logout</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Header Section -->
    <header class="admin-hero">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6 animate__animated animate__fadeInLeft">
                    <h1 class="display-4 fw-bold mb-3">Admin Control Panel</h1>
                    <p class="lead opacity-75 mb-4">
                        Manage your educational ecosystem efficiently. Oversee news aggregation, monitor user activity, and maintain EduMap resources.
                    </p>
                    <div class="d-flex gap-2">
                        <a href="AdminDashboard.jsp" class="btn btn-light btn-lg rounded-pill px-4 text-primary fw-bold">Get Started</a>
                        <a href="#dashboard" class="btn btn-outline-light btn-lg rounded-pill px-4">View Stats</a>
                    </div>
                </div>
                <div class="col-lg-6 text-center animate__animated animate__zoomIn">
                    <img src="img/Frame3.png" alt="Admin Illustration" style="border-radius:10px;" class="hero-img">
                </div>
            </div>
        </div>
    </header>

    <!-- Main Dashboard Body -->
    <main class="container" id="dashboard" style="margin-top: 80px;">
        <div class="text-center mb-5">
            <h2 class="fw-bold">Management Overview</h2>
            <div class="mx-auto bg-primary" style="height: 4px; width: 60px;"></div>
        </div>

        <div class="row g-4 justify-content-center">
            <!-- Home Card -->
            <div class="col-md-6 col-lg-4">
                <a href="adminHome.jsp" class="dashboard-card card p-4 text-center">
                    <div class="card-body">
                        <div class="icon-circle">
                            <i class="fa fa-home"></i>
                        </div>
                        <h5 class="fw-bold text-dark">Admin Home</h5>
                        <p class="text-muted small">Return to the main administrative landing page.</p>
                    </div>
                </a>
            </div>

            <!-- Users Card -->
            <div class="col-md-6 col-lg-4">
                <a href="Customers.jsp" class="dashboard-card card p-4 text-center">
                    <div class="card-body">
                        <div class="icon-circle">
                            <i class="fa fa-users"></i>
                        </div>
                        <h5 class="fw-bold text-dark">Manage Users</h5>
                        <p class="text-muted small">View and manage all registered EduMap customers.</p>
                    </div>
                </a>
            </div>

            <!-- News Card -->
            <div class="col-md-6 col-lg-4">
                <a href="AdminDashboard.jsp" class="dashboard-card card p-4 text-center">
                    <div class="card-body">
                        <div class="icon-circle">
                            <i class="fa fa-map-location-dot"></i>
                        </div>
                        <h5 class="fw-bold text-dark">Content Details</h5>
                        <p class="text-muted small">Add or update geographical and news data points.</p>
                    </div>
                </a>
            </div>
        </div>
    </main>

    <!-- Footer -->
    <footer>
            <div class="footer-line text-center">
                <small>&copy; 2025-26 EduMap. All Rights Reserved. Designed for Excellence.</small>
            </div>
    </footer>

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>