<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Business News Aggregator | SignUp</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <!-- Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <!-- Bootstrap 5 for modern layout -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome 6 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root {
            --primary-blue: #0056b3;
            --dark-navy: #0a192f;
            --bg-gray: #f4f7f6;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--bg-gray);
            color: #333;
        }

        /* --- MODERN NAVBAR --- */
        .navbar {
            background: #ffffff !important;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            padding: 15px 0;
        }
        .navbar-brand img { height: 45px; }
        .nav-link { font-weight: 600; color: var(--dark-navy) !important; }
        .btn-login-header {
            background: var(--primary-blue);
            color: white;
            border-radius: 50px;
            padding: 8px 25px;
            font-weight: 600;
            transition: 0.3s;
        }

        /* --- REGISTRATION SECTION --- */
        .reg-wrapper {
            padding: 80px 0;
            background: linear-gradient(135deg, #0a192f 0%, #0056b3 100%);
        }
        .reg-card {
            background: #ffffff;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            border: none;
        }
        .reg-header {
            background: #f8f9fa;
            padding: 30px;
            text-align: center;
            border-bottom: 1px solid #eee;
        }
        .reg-header h3 { font-weight: 700; color: var(--dark-navy); }
        
        .form-padding { padding: 40px; }
        .input-group-text {
            background-color: #f8f9fa;
            border-right: none;
            color: var(--primary-blue);
        }
        .form-control {
            border-left: none;
            padding: 12px;
            font-size: 0.9rem;
        }
        .form-control:focus {
            box-shadow: none;
            border-color: #dee2e6;
        }
        .label-custom {
            font-weight: 600;
            font-size: 0.85rem;
            margin-bottom: 5px;
            color: #555;
        }

        .btn-reg {
            background: var(--primary-blue);
            color: white;
            border: none;
            padding: 15px;
            width: 100%;
            border-radius: 10px;
            font-weight: 700;
            letter-spacing: 1px;
            transition: 0.3s;
        }
        .btn-reg:hover { background: #004494; transform: translateY(-2px); }

        /* --- FOOTER --- */
        .footer-main {
            background: var(--dark-navy);
            color: #a0aec0;
            padding: 80px 0 20px;
        }
        .footer-main h5 { color: #fff; margin-bottom: 25px; font-weight: 700; }
        .footer-main a { color: #a0aec0; text-decoration: none; transition: 0.3s; }
        .footer-main a:hover { color: #fff; }
        .footer-bottom {
            background: #060e1a;
            padding: 20px 0;
            font-size: 0.85rem;
        }
    </style>
</head>
<body>

<% if(request.getParameter("Done")!=null) { %>
    <script>alert('Registration Successful...Please Login Here!');</script>
<% } %>

    <!-- Header / Navbar -->
    <nav class="navbar navbar-expand-lg sticky-top">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">
                <img src="images/BLogo.png" height="60" alt="Logo">
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav mx-auto">
                    <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">About Us</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Services</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Contact</a></li>
                </ul>
                <div class="dropdown">
                    <button class="btn btn-login-header dropdown-toggle" type="button" data-bs-toggle="dropdown">
                        LOGIN
                    </button>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li><a class="dropdown-item" href="CustomerLogin.jsp">Subscriber</a></li>
                        <li><a class="dropdown-item" href="adminLogin.jsp">Admin</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </nav>

    <!-- Registration Section -->
    <section class="reg-wrapper">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-10 col-xl-8">
                    <div class="reg-card shadow-lg">
                        <div class="reg-header">
                            <h3>Create Your Account</h3>
                            <p class="text-muted small">Join EduMap to access premium business insights</p>
                        </div>
                        
                        <form action="CustomerRegistration" method="post" class="form-padding">
                            <div class="row">
                                <!-- Name -->
                                <div class="col-md-6 mb-3">
                                    <label class="label-custom">Full Name</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="fa fa-user"></i></span>
                                        <input type="text" name="name" class="form-control" placeholder="John Doe" required>
                                    </div>
                                </div>
                                <!-- Mobile -->
                                <div class="col-md-6 mb-3">
                                    <label class="label-custom">Mobile Number</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="fa fa-phone"></i></span>
                                        <input type="text" name="mobile" class="form-control" placeholder="10 Digit Number" maxlength="10" required>
                                    </div>
                                </div>
                                <!-- Email -->
                                <div class="col-md-12 mb-3">
                                    <label class="label-custom">Email Address</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="fa fa-envelope"></i></span>
                                        <input type="email" name="email" class="form-control" placeholder="john@example.com" required>
                                    </div>
                                </div>
                                <!-- Address -->
                                <div class="col-md-12 mb-3">
                                    <label class="label-custom">Address</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="fa fa-location-dot"></i></span>
                                        <input type="text" name="address" class="form-control" placeholder="City, Country" required>
                                    </div>
                                </div>
                                <!-- Password -->
                                <div class="col-md-6 mb-3">
                                    <label class="label-custom">Password</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="fa fa-lock"></i></span>
                                        <input type="password" name="password" class="form-control" placeholder="************" required>
                                    </div>
                                </div>
                                <!-- User Type -->
                                <div class="col-md-6 mb-4">
                                    <label class="label-custom">Account Type</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="fa fa-users"></i></span>
                                        <select name="user_type" class="form-control" required>
                                            <option value="" selected disabled>Choose...</option>
                                            <option value="student">Subscriber / Customer</option>
                                            <option value="owner">Contributor / Owner</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                            
                            <button type="submit" class="btn-reg shadow">SIGN UP NOW</button>
                            
                            <div class="text-center mt-4">
                                <p class="small text-muted">Already have an account? <a href="CustomerLogin.jsp" class="text-primary fw-bold text-decoration-none">Login here</a></p>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Professional Footer -->
    <footer class="footer-main">
        <div class="container">
            <div class="row">
                <div class="col-lg-4 mb-4">
                    <img src="Images/logo.png" alt="EduMap" class="mb-4" style="height: 40px; filter: brightness(0) invert(1);">
                    <p class="small">EduMap provides the highest quality global news and market analysis. We connect information seekers with expert data to empower daily decisions.</p>
                </div>
                <div class="col-lg-2 col-md-4 mb-4">
                    <h5>Links</h5>
                    <ul class="list-unstyled">
                        <li><a href="#">Market News</a></li>
                        <li><a href="#">Company Reports</a></li>
                        <li><a href="#">Economic Data</a></li>
                    </ul>
                </div>
                <div class="col-lg-2 col-md-4 mb-4">
                    <h5>Support</h5>
                    <ul class="list-unstyled">
                        <li><a href="#">Help Center</a></li>
                        <li><a href="#">Terms of Use</a></li>
                        <li><a href="#">Privacy Policy</a></li>
                    </ul>
                </div>
                <div class="col-lg-4 col-md-4 mb-4">
                    <h5>Get in Touch</h5>
                    <p class="small"><i class="fa fa-envelope me-2"></i> info@edumap.com</p>
                    <p class="small"><i class="fa fa-location-dot me-2"></i> Toronto, Canada</p>
                    <div class="mt-3">
                        <a href="#" class="me-3"><i class="fab fa-facebook fa-lg"></i></a>
                        <a href="#" class="me-3"><i class="fab fa-twitter fa-lg"></i></a>
                        <a href="#"><i class="fab fa-linkedin fa-lg"></i></a>
                    </div>
                </div>
            </div>
        </div>
    </footer>
    <div class="footer-bottom text-center">
        <div class="container">
            &copy; 2025-26 All Rights Reserved | <strong>Business News Media</strong>
        </div>
    </div>

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>