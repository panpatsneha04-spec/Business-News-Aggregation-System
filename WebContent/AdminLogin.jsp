<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login | Global Auto Insight</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            /* PROFESSIONAL BUSINESS NEWS BACKGROUND */
            background: linear-gradient(rgba(0, 0, 0, 0.65), rgba(0, 0, 0, 0.85)), 
                        url('https://images.unsplash.com/photo-1495020689067-958852a7765e?q=80&w=2070&auto=format&fit=crop');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
        }
        .glass-card {
            background: rgba(255, 255, 255, 0.92);
            backdrop-filter: blur(15px);
            -webkit-backdrop-filter: blur(15px);
            padding: 50px 40px;
            border-radius: 15px;
            width: 100%;
            max-width: 420px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.5);
            border: 1px solid rgba(255, 255, 255, 0.3);
        }
        .admin-icon {
            background: #d63031; /* Switched to brand red for a professional pop */
            color: #fff;
            width: 75px; height: 75px;
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            font-size: 32px; margin: 0 auto 20px auto;
            box-shadow: 0 8px 15px rgba(214, 48, 49, 0.3);
        }
        .form-control:focus {
            border-color: #d63031;
            box-shadow: none;
        }
        .btn-login {
            background: #d63031; border: none; height: 50px; 
            font-weight: 600; color: white;
            letter-spacing: 1px;
            transition: all 0.3s ease;
        }
        .btn-login:hover { 
            background: #b71c1c; 
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(214, 48, 49, 0.4);
        }
    </style>
</head>
<body>

    <div class="glass-card text-center">
        <div class="admin-icon">
            <i class="fas fa-user-shield"></i>
        </div>

        <h3 class="fw-bold text-dark mb-1">Admin Access</h3>
        <p class="text-muted small mb-4">Sign in to manage Global Auto Insight</p>
        
        <!-- Error Message Display -->
        <% if(request.getAttribute("err") != null) { %>
            <div class="alert alert-danger py-2 small border-0 mb-4">
                <i class="fas fa-exclamation-circle me-1"></i> <%= request.getAttribute("err") %>
            </div>
        <% } %>
        
        <form action="AdminLogin" method="POST">
            <div class="form-floating mb-3">
                <input type="text" name="username" class="form-control" id="uInput" placeholder="User" required>
                <label for="uInput"><i class="fas fa-user me-2"></i>Username</label>
            </div>
            
            <div class="form-floating mb-4">
                <input type="password" name="password" class="form-control" id="pInput" placeholder="Password" required>
                <label for="pInput"><i class="fas fa-lock me-2"></i>Password</label>
            </div>
            
            <button type="submit" class="btn btn-primary w-100 btn-login">
                LOGIN DASHBOARD
            </button>
        </form>

        <div class="mt-4 pt-3 border-top">
            <a href="index.jsp" class="text-decoration-none text-muted small">
                <i class="fas fa-arrow-left me-1"></i> Back to Website
            </a>
        </div>
    </div>

</body>
</html>