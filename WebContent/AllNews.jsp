<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*, java.text.SimpleDateFormat" %>
<%
    // Database Config
    String dbUrl = "jdbc:mysql://localhost:3306/newsdb";
    String dbUser = "root";
    String dbPass = "";
    
    String searchQuery = request.getParameter("search");
    String catFilter = request.getParameter("category");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>News Worldwide | Global Auto Insight</title>
    
    <!-- Bootstrap 5 & FontAwesome -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root {
            --brand-red: #e74c3c;
            --dark-bg: #1a1a1a;      /* Deep Footer Color */
            --page-bg: #A9A9A9;      /* Soft Gray Background */
            --card-bg: #ffffff;      /* White Cards */
            --text-main: #2d3436;
            --text-muted: #636e72;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--page-bg);
            color: var(--text-main);
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        /* Navbar Styling */
        .navbar {
            background: #ffffff !important;
            border-bottom: 2px solid var(--brand-red);
            padding: 12px 0;
        }
        .navbar-brand img { height: 45px; }
        .nav-link { 
            font-weight: 700; 
            text-transform: uppercase; 
            font-size: 13px; 
            color: var(--text-main) !important;
        }
        .nav-link:hover, .nav-link.active { color: var(--brand-red) !important; }

        /* Page Title */
        .section-title {
            border-left: 5px solid var(--brand-red);
            padding-left: 15px;
            font-weight: 800;
            font-size: 26px;
            text-transform: uppercase;
            color: var(--text-main);
        }

        /* Search Bar Tweaks */
        .search-container .form-control {
            border: 1px solid #ddd;
            border-radius: 5px 0 0 5px;
        }
        .search-container .btn-dark {
            background: var(--text-main);
            border-radius: 0 5px 5px 0;
        }

        /* News Card Background & Shadow */
        .news-card {
            background-color: var(--card-bg);
            border: none;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 10px 25px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
            height: 100%;
        }
        .news-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
        }

        .img-container {
            position: relative;
            height: 220px;
        }
        .img-container img {
            width: 100%; height: 100%; object-fit: cover;
        }

        .category-badge {
            position: absolute;
            top: 15px; left: 15px;
            background-color: var(--brand-red);
            color: white;
            padding: 5px 14px;
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            border-radius: 4px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        }

        .card-body { padding: 25px; }
        .card-title {
            font-size: 19px;
            font-weight: 800;
            color: #111;
            text-transform: uppercase;
            line-height: 1.3;
            height: 50px; /* Limits to ~2 lines */
            overflow: hidden;
        }
        
        .meta-info {
            font-size: 12px;
            color: var(--brand-red);
            font-weight: 600;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
        }

        .card-text {
            font-size: 14px;
            color: var(--text-muted);
            line-height: 1.6;
            margin-bottom: 20px;
        }

        /* Buttons */
        .btn-read-more {
            background: transparent;
            border: 2px solid var(--brand-red);
            color: var(--brand-red);
            border-radius: 50px;
            padding: 8px 25px;
            font-weight: 700;
            font-size: 13px;
            text-decoration: none;
            transition: 0.3s;
            text-align: center;
            flex-grow: 1;
        }
        .btn-read-more:hover {
            background-color: var(--brand-red);
            color: #fff;
        }

        .btn-comment {
            background: #f8f9fa;
            border: 1px solid #eee;
            width: 42px; height: 42px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--text-muted);
            transition: 0.3s;
        }
        .btn-comment:hover { 
            background: var(--text-main); 
            color: #fff; 
        }

        /* --- DARK FOOTER --- */
        footer {
            background-color: var(--dark-bg);
            color: #bdc3c7;
            padding: 60px 0 30px;
            margin-top: auto;
        }
        footer h5 {
            color: #ffffff;
            font-weight: 700;
            text-transform: uppercase;
            margin-bottom: 20px;
            font-size: 16px;
        }
        footer a {
            color: #bdc3c7;
            text-decoration: none;
            font-size: 14px;
            transition: 0.3s;
        }
        footer a:hover { color: var(--brand-red); }
        .footer-bottom {
            border-top: 1px solid #2c3e50;
            margin-top: 40px;
            padding-top: 20px;
            font-size: 13px;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg sticky-top shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            <img src="images/BLogo.png" height="60" alt="Logo">
        </a>
        <div class="collapse navbar-collapse" id="mainNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="CustomerHome.jsp">Home</a></li>
                <li class="nav-item"><a class="nav-link active" href="AllNews.jsp">News Worldwide</a></li>
                <li class="nav-item"><a class="nav-link" href="./AllNews.jsp?search=Japan">Market Insights</a></li>
                <li class="nav-item"><a class="nav-link" href="index.jsp?logout">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-5 mb-5">
    
    <div class="row align-items-center mb-5">
        <div class="col-md-7">
            <h2 class="section-title">Latest Stories of News Worldwide</h2>
        </div>
        <div class="col-md-5">
            <form action="NewsWorldWide.jsp" method="GET" class="search-container">
                <div class="input-group">
                    <input type="text" name="search" class="form-control" placeholder="Search headline..." value="<%= (searchQuery != null)?searchQuery:"" %>">
                    <button class="btn btn-dark" type="submit"><i class="fas fa-search"></i></button>
                </div>
            </form>
        </div>
    </div>

    <!-- News Grid -->
    <div class="row g-4">
        <%
        Connection conn = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(dbUrl, dbUser, dbPass);
            String sql = "SELECT * FROM news WHERE 1=1";
            if(searchQuery != null && !searchQuery.isEmpty()) sql += " AND title LIKE ?";
            sql += " ORDER BY created_at DESC";

            PreparedStatement pstmt = conn.prepareStatement(sql);
            if(searchQuery != null && !searchQuery.isEmpty()) pstmt.setString(1, "%"+searchQuery+"%");

            ResultSet rs = pstmt.executeQuery();
            while(rs.next()) {
        %>
        <div class="col-md-4">
            <div class="card news-card">
                <div class="img-container">
                    <div class="category-badge"><%= rs.getString("category") %></div>
                    <img src="uploads/<%= rs.getString("image") %>" alt="Car Image" 
                         onerror="this.src='https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?auto=format&fit=crop&w=500&q=60'">
                </div>
                <div class="card-body">
                    <div class="meta-info">
                        <i class="far fa-calendar-alt me-2"></i> 
                        <%= new SimpleDateFormat("MMM dd, yyyy").format(rs.getTimestamp("created_at")) %>
                    </div>
                    <h5 class="card-title"><%= rs.getString("title") %></h5>
                    <p class="card-text">
                        <%= rs.getString("short_desc").substring(0, Math.min(rs.getString("short_desc").length(), 100)) %>...
                    </p>
                    
                    <div class="d-flex align-items-center gap-2 mt-auto">
                        <a href="ReadNews.jsp?id=<%= rs.getInt("id") %>" class="btn-read-more">READ MORE</a>
                        <button class="btn-comment"><i class="fas fa-comment"></i></button>
                    </div>
                </div>
            </div>
        </div>
        <% 
            }
        } catch(Exception e) { out.print(e.getMessage()); } 
        finally { if(conn != null) conn.close(); }
        %>
    </div>
</div>

<!-- FOOTER SECTION -->
<footer>
    <div class="container">
        <div class="row">
            <div class="col-md-4">
                <h5>Business News Aggregator</h5>
                <p class="small">Leading source for smarter mobility insights and global automotive news. Stay ahead in the fast-moving world of transportation.</p>
                <div class="mt-3">
                    <a href="#" class="me-3"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" class="me-3"><i class="fab fa-twitter"></i></a>
                    <a href="#" class="me-3"><i class="fab fa-linkedin-in"></i></a>
                </div>
            </div>
            <div class="col-md-2">
                <h5>Navigation</h5>
                <ul class="list-unstyled">
                    <li><a href="index.jsp">Home</a></li>
                    <li><a href="NewsWorldWide.jsp">News</a></li>
                    <li><a href="AllNews.jsp?category=Indian Economy">Insights</a></li>
                </ul>
            </div>
            <div class="col-md-2">
                <h5>Support</h5>
                <ul class="list-unstyled">
                    <li><a href="#">Privacy Policy</a></li>
                    <li><a href="#">Terms of Use</a></li>
                    <li><a href="#">Contact Us</a></li>
                </ul>
            </div>
            <div class="col-md-4">
                <h5>Subscribe</h5>
                <p class="small">Get daily automotive updates delivered to your inbox.</p>
                <div class="input-group mb-3">
                    <input type="text" class="form-control bg-dark border-secondary text-white" placeholder="Email Address">
                    <button class="btn btn-danger" type="button">Join</button>
                </div>
            </div>
        </div>
        <div class="footer-bottom text-center">
            &copy; 2026 Business News Aggregator. Proudly serving the automotive community.
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>