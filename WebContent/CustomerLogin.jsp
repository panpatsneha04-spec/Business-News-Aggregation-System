<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Business News Aggregator | SignIn</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <!-- Fonts & CSS -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    
    <style>
        :root {
            --primary-color: #0d6efd; /* Modern Blue */
            --dark-navy: #0a192f;
            --bg-light: #f4f7f6;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(rgba(10, 25, 47, 0.7), rgba(10, 25, 47, 0.7)), 
                        url('https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?q=80&w=2070&auto=format&fit=crop') no-repeat center center fixed;
            background-size: cover;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* --- Modern Navbar --- */
        .navbar {
            background: rgba(255, 255, 255, 0.95) !important;
            backdrop-filter: blur(10px);
            padding: 12px 0;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .navbar-brand img { height: 40px; }
        .nav-link { font-weight: 600; color: var(--dark-navy) !important; }
        .btn-login-toggle {
            background: var(--primary-color);
            color: white;
            border-radius: 50px;
            padding: 8px 24px;
            font-weight: 600;
        }

        /* --- Login Card --- */
        .login-container {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
        }
        .login-card {
            background: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.3);
            width: 100%;
            max-width: 450px;
            border: 1px solid rgba(255, 255, 255, 0.3);
        }
        .login-card h3 {
            font-weight: 700;
            color: var(--dark-navy);
            margin-bottom: 10px;
        }
        .form-label { font-weight: 600; font-size: 0.9rem; }
        .input-group-text { background: transparent; border-right: none; color: #6c757d; }
        .form-control { border-left: none; padding: 12px; border-radius: 0 8px 8px 0; }
        .form-control:focus { box-shadow: none; border-color: #dee2e6; }
        
        .btn-login {
            background: var(--primary-color);
            border: none;
            padding: 12px;
            border-radius: 8px;
            font-weight: 700;
            letter-spacing: 1px;
            transition: 0.3s;
        }
        .btn-login:hover { background: #0b5ed7; transform: translateY(-2px); }

        .forgot-link { font-size: 0.85rem; text-decoration: none; color: #6c757d; }
        .forgot-link:hover { color: var(--primary-color); }

        /* --- Footer --- */
        .footer {
            background: var(--dark-navy);
            color: rgba(255, 255, 255, 0.7);
            padding: 30px 0;
            text-align: center;
        }
        .footer a { color: white; text-decoration: none; font-weight: 600; }
    </style>
</head>
<body>

<%
    if(request.getParameter("Done")!=null) {
        out.println("<div class='alert alert-success position-absolute top-0 start-50 translate-middle-x mt-3' style='z-index:9999;'>Registration Successful! Please Login.</div>");	
    }
    if(request.getParameter("fail")!=null) {
        out.println("<div class='alert alert-warning position-absolute top-0 start-50 translate-middle-x mt-3' style='z-index:9999;'>Account not activated by Admin yet.</div>");	
    }
%>

    <!-- Modern Header -->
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
                    <!-- <li class="nav-item"><a class="nav-link" href="#">About Us</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Services</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Contact</a></li> -->
                </ul>
                <div class="dropdown">
                    <button class="btn btn-login-toggle dropdown-toggle" type="button" data-bs-toggle="dropdown">
                        LOGIN
                    </button>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li><a class="dropdown-item" href="CustomerLogin.jsp">Subscriber</a></li>
                        <li><a class="dropdown-item" href="AdminLogin.jsp">Admin</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </nav>

    <!-- Main Content: Login Body -->
    <div class="login-container">
        <div class="login-card animate__animated animate__fadeInUp">
            <div class="text-center mb-4">
                <i class="fa fa-user-circle fa-4x text-primary mb-3"></i>
                <h3>Sign In</h3>
                <p class="text-muted small">Access your Global Business Insights</p>
            </div>

            <form action="CustomerLogedin" method="post">
                <div class="mb-3">
                    <label class="form-label">Email Address</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="fa fa-envelope"></i></span>
                        <input type="email" name="email" class="form-control" placeholder="name@example.com" required>
                    </div>
                </div>

                <div class="mb-2">
                    <label class="form-label">Password</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="fa fa-lock"></i></span>
                        <input type="password" name="password" class="form-control" placeholder="************" required>
                    </div>
                </div>

               <!--  <div class="text-end mb-4">
                    <a href="ForgotPass.jsp" class="forgot-link">Forgot Password?</a>
                </div> -->

                <button type="submit" class="btn btn-primary btn-login w-100 mb-3">LOGIN</button>
                
                <div class="text-center">
                    <p class="small text-muted">Don't have an account? <a href="CustomerRegistration.jsp" class="text-primary fw-bold text-decoration-none">Register Now</a></p>
                </div>
            </form>
        </div>
    </div>

    <!-- Modern Footer -->
    <footer class="footer">
        <div class="container">
            <p class="mb-1">&copy; 2025-26 All Rights Reserved | <strong>Business News Media</strong></p>
            <div class="small opacity-75">
                <a href="#">Privacy Policy</a> &bull; <a href="#">Terms of Service</a>
            </div>
        </div>
    </footer>

    <!-- Scripts -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>