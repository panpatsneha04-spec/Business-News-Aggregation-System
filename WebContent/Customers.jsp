<%@page import="com.database.ConnectionProvider"%>
<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Manage Customers | EduMap Admin</title>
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
            --success-color: #1cc88a;
            --bg-color: #f8f9fc;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--bg-color);
            color: #2c3e50;
        }

        /* --- Header & Navbar --- */
        .navbar {
            background: #ffffff !important;
            box-shadow: 0 2px 15px rgba(0,0,0,0.1);
            padding: 0.8rem 0;
        }
        .navbar-brand img { height: 40px; }
        .nav-link {
            font-weight: 600;
            color: #5a5c69 !important;
            margin: 0 10px;
            transition: 0.3s;
        }
        .nav-link:hover { color: var(--primary-color) !important; }

        /* --- Breadcrumb Header --- */
        .page-header {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            padding: 60px 0;
            color: white;
            margin-bottom: -40px;
        }

        /* --- Table Card --- */
        .data-card {
            background: white;
            border-radius: 15px;
            border: none;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 120, 0.15);
            padding: 30px;
        }

        .table {
            vertical-align: middle;
        }
        .table thead {
            background-color: #f8f9fc;
            color: #4e73df;
            text-transform: uppercase;
            font-size: 0.85rem;
            letter-spacing: 1px;
        }

        /* --- Badges --- */
        .badge-active {
            background-color: rgba(28, 200, 138, 0.1);
            color: #1cc88a;
            padding: 8px 12px;
            border-radius: 8px;
            font-weight: 600;
            display: inline-block;
        }
        .btn-activate {
            border-radius: 8px;
            font-weight: 600;
            padding: 6px 15px;
            transition: 0.3s;
        }

        /* --- Features Section --- */
        .feature-card {
            border: none;
            border-radius: 12px;
            transition: 0.3s;
            height: 100%;
        }
        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
        }

        /* --- Footer --- */
        footer {
            background: #1a1c23;
            color: #949a9f;
            padding: 40px 0;
            margin-top: 80px;
        }
        footer a { color: white; text-decoration: none; }
        footer a:hover { color: var(--primary-color); }
    </style>
</head>
<body>

<%
    if(request.getParameter("activate") != null) {
        out.println("<div class='alert alert-success alert-dismissible fade show text-center' role='alert'>" +
                    "<strong>Success!</strong> Customer Account Activated." +
                    "<button type='button' class='btn-close' data-bs-dismiss='alert' aria-label='Close'></button></div>");
    }
%>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg sticky-top">
        <div class="container">
            <a class="navbar-brand" href="adminHome.jsp">
                <img src="images/BLogo.png" height="60" alt="Logo">
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navMenu">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="adminHome.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="AdminDashboard.jsp">Add Details</a></li>
                    <li class="nav-item"><a class="nav-link text-primary fw-bold" href="Customers.jsp">Customers</a></li>
                    <li class="nav-item ms-lg-3">
                        <a href="index.jsp?logout" class="btn btn-outline-danger btn-sm rounded-pill px-4">Logout</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Page Header -->
    <section class="page-header text-center">
        <div class="container">
            <h1 class="fw-bold">Administrator Panel</h1>
            <p class="opacity-75">Review and manage student/customer registrations</p>
        </div>
    </section>

    <!-- Main Content -->
    <main class="container">
        <div class="row justify-content-center">
            <div class="col-lg-12">
                <div class="data-card animate__animated animate__fadeInUp">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h4 class="fw-bold m-0 text-primary">Customer Directory</h4>
                        <button class="btn btn-sm btn-outline-primary" onclick="window.print()"><i class="fa fa-print me-2"></i>Export List</button>
                    </div>

                    <div class="table-responsive">
                        <table class="table table-hover">
                            <thead>
                                <tr>
                                    <th>#</th>
                                    <th>Customer Name</th>
                                    <th>Contact Info</th>
                                    <th>Address</th>
                                    <th>Status</th>
                                    <th class="text-center">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                Connection con = ConnectionProvider.getConnection();
                                PreparedStatement ps1 = con.prepareStatement("SELECT * FROM `customer_details` ORDER BY id DESC");
                                ResultSet rs1 = ps1.executeQuery();
                                int i = 0;
                                while (rs1.next()) {
                                    i++;
                                    String email = rs1.getString("email");
                                    String status = rs1.getString("status");
                                %>
                                <tr>
                                    <td><span class="text-muted"><%=i%></span></td>
                                    <td>
                                        <div class="fw-bold"><%=rs1.getString("name")%></div>
                                        <small class="text-muted"><%=email%></small>
                                    </td>
                                    <td><i class="fa fa-phone me-1 small"></i> <%=rs1.getString("mobile")%></td>
                                    <td><small><%=rs1.getString("address")%></small></td>
                                    <td>
                                        <% if(status.equals("Active")) { %>
                                            <span class="badge-active"><i class="fa fa-check-circle me-1"></i> Active</span>
                                        <% } else { %>
                                            <span class="badge bg-light text-warning px-3 py-2"><i class="fa fa-clock me-1"></i> Pending</span>
                                        <% } %>
                                    </td>
                                    <td class="text-center">
                                        <% if(status.equals("Not Active")) { %>
                                            <a href="CustomerLogedin?email=<%=email%>" class="btn btn-primary btn-sm btn-activate shadow-sm">
                                                Activate Account
                                            </a>
                                        <% } else { %>
                                            <button class="btn btn-light btn-sm disabled" style="cursor: not-allowed;">Authorized</button>
                                        <% } %>
                                    </td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <!-- Features Section -->
    <section class="container mt-5 py-5">
        <div class="text-center mb-5">
            <h2 class="fw-bold">Platform Management</h2>
            <p class="text-muted">Explore admin tools for hassle-free operations</p>
        </div>
        <div class="row g-4">
            <div class="col-md-4">
                <div class="card feature-card shadow-sm p-4 text-center">
                    <div class="card-body">
                        <div class="mb-3"><i class="fa fa-users-cog fa-3x text-primary"></i></div>
                        <h5 class="fw-bold">User Management</h5>
                        <p class="small text-muted">Directly control user authentication and data access levels.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card feature-card active shadow-sm p-4 text-center border-primary border-top border-4">
                    <div class="card-body">
                        <div class="mb-3"><i class="fa fa-shield-alt fa-3x text-primary"></i></div>
                        <h5 class="fw-bold">Verified Database</h5>
                        <p class="small text-muted">Ensure all educational data providers are verified and secure.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card feature-card shadow-sm p-4 text-center">
                    <div class="card-body">
                        <div class="mb-3"><i class="fa fa-chart-line fa-3x text-primary"></i></div>
                        <h5 class="fw-bold">System Analytics</h5>
                        <p class="small text-muted">Monitor subscriber growth and daily platform traffic.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <div class="container text-center">
            <p class="mb-0">&copy; 2025-26 EduMap Admin Dashboard. All Rights Reserved.</p>
            <div class="mt-2">
                <a href="#" class="mx-2">Privacy Policy</a> | <a href="#" class="mx-2">Terms of Service</a>
            </div>
        </div>
    </footer>

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>