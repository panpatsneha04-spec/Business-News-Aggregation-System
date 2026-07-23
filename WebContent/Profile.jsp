<%@page import="com.database.ConnectionProvider"%>
<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>My Profile | EduMap</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <!-- CSS Dependencies -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    
    <style>
        :root {
            --primary-color: #4e73df;
            --secondary-color: #224abe;
            --bg-color: #f4f7f6;
            --card-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--bg-color);
            color: #333;
        }

        /* Navbar Styling */
        .navbar {
            background: white !important;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            padding: 15px 0;
        }

        /* Profile Header Gradient */
        .profile-header-bg {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            height: 200px;
            width: 100%;
            border-radius: 0 0 50px 50px;
        }

        /* Profile Card */
        .profile-card {
            background: white;
            border-radius: 20px;
            box-shadow: var(--card-shadow);
            margin-top: -100px;
            padding: 40px;
            border: none;
        }

        .user-avatar-container {
            position: relative;
            margin-top: -110px;
            margin-bottom: 20px;
        }

        .user-avatar {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            border: 6px solid white;
            object-fit: cover;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            background-color: #eee;
        }

        /* Form Styling */
        .form-label {
            font-weight: 600;
            font-size: 0.9rem;
            color: #555;
            margin-top: 15px;
        }

        .form-control {
            border-radius: 10px;
            padding: 12px 15px;
            border: 1px solid #ddd;
            background-color: #fcfcfc;
        }

        .form-control:focus {
            box-shadow: 0 0 0 3px rgba(78, 115, 223, 0.2);
            border-color: var(--primary-color);
        }

        .btn-update {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            border: none;
            border-radius: 10px;
            padding: 12px 30px;
            font-weight: 600;
            color: white;
            margin-top: 30px;
            transition: 0.3s;
            width: 100%;
        }

        .btn-update:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(78, 115, 223, 0.4);
            color: white;
        }

        /* Footer */
        .footer-bottom {
            background: #fff;
            padding: 30px 0;
            margin-top: 80px;
            border-top: 1px solid #eee;
        }
    </style>
</head>
<body>

    <!-- Header Section -->
    <nav class="navbar navbar-expand-lg sticky-top">
        <div class="container">
            <a class="navbar-brand" href="CustomerHome.jsp">
                <img src="images/BLogo.png" height="60" alt="EduMap">
            </a>
            <div class="ms-auto d-flex align-items-center">
                <a href="CustomerHome.jsp" class="nav-link px-3 fw-bold">Home</a>
                <a href="Profile.jsp" class="nav-link px-3 fw-bold text-primary">Profile</a>
                <a href="index.jsp?logout" class="btn btn-outline-danger btn-sm ms-3">Logout</a>
            </div>
        </div>
    </nav>

    <!-- Header Background -->
    <div class="profile-header-bg"></div>

    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="profile-card text-center">
                    
                    <%
                        String email = (session.getAttribute("email") != null) ? session.getAttribute("email").toString() : "";
                        Connection con = ConnectionProvider.getConnection();
                        PreparedStatement ps = con.prepareStatement("SELECT * FROM customer_details WHERE email=?");
                        ps.setString(1, email);
                        ResultSet rs = ps.executeQuery();
                        
                        if (rs.next()) {
                            String pImage = rs.getString("file_name");
                    %>
                    
                    <!-- Avatar Section -->
                    <div class="user-avatar-container">
                        <img src="ProfilePic/<%= (pImage != null) ? pImage : "default.png" %>" class="user-avatar" alt="User">
                        <h3 class="fw-bold mt-3 mb-0"><%= rs.getString("name") %></h3>
                        <p class="text-muted"><%= rs.getString("email") %></p>
                    </div>
                    <!-- Profile Form -->
                    <form action="CustomerProfile" method="post" enctype="multipart/form-data" class="text-start mt-4">
                        <div class="row">
                            <div class="col-md-6">
                                <label class="form-label"><i class="fa fa-user me-2"></i>Full Name</label>
                                <input type="text" class="form-control" name="name" value="<%= rs.getString("name") %>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label"><i class="fa fa-phone me-2"></i>Mobile Number</label>
                                <input type="text" class="form-control" name="mobile" maxlength="10" value="<%= rs.getString("mobile") %>" required>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-12">
                                <label class="form-label"><i class="fa fa-envelope me-2"></i>Email Address</label>
                                <input type="email" class="form-control" name="email" value="<%= rs.getString("email") %>" readonly style="background-color: #f0f0f0; cursor: not-allowed;">
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-12">
                                <label class="form-label"><i class="fa fa-map-marker-alt me-2"></i>Residential Address</label>
                                <input type="text" class="form-control" name="address" value="<%= rs.getString("address") %>" required>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-12">
                                <label class="form-label"><i class="fa fa-camera me-2"></i>Change Profile Photo</label>
                                <input type="file" class="form-control" name="file_name">
                                <small class="text-muted">Leave empty to keep current photo.</small>
                            </div>
                        </div>

                        <div class="text-center">
                            <button type="submit" class="btn btn-update">
                                <i class="fa fa-save me-2"></i> Update Profile Information
                            </button>
                        </div>
                    </form>
                    <% } %>
                </div>
            </div>
        </div>
    </div>

    <!-- Extra Features Section -->
    <section class="container mt-5 py-5">
        <div class="row text-center g-4">
            <div class="col-md-4">
                <div class="p-4 bg-white rounded-4 shadow-sm h-100">
                    <div class="text-primary mb-3"><i class="fa fa-search fa-2x"></i></div>
                    <h5 class="fw-bold">Seamless Search</h5>
                    <p class="text-muted small">Search educational news and listings with our integrated map view.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="p-4 bg-white rounded-4 shadow-sm h-100 border-primary border-top border-4">
                    <div class="text-primary mb-3"><i class="fa fa-user-check fa-2x"></i></div>
                    <h5 class="fw-bold">Verified Data</h5>
                    <p class="text-muted small">All educational insights are verified by the EduMap expert team.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="p-4 bg-white rounded-4 shadow-sm h-100">
                    <div class="text-primary mb-3"><i class="fa fa-shield-alt fa-2x"></i></div>
                    <h5 class="fw-bold">Hassle Free</h5>
                    <p class="text-muted small">Instantly apply to news listings and bookmark your favorites.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer-bottom">
        <div class="container text-center">
            <p class="mb-0 text-muted">&copy; 2025-26 EduMap. All Rights Reserved.</p>
        </div>
    </footer>

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>