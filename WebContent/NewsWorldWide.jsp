<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*, java.text.SimpleDateFormat" %>
<%
    // 1. Database & Session Config
    String dbUrl = "jdbc:mysql://localhost:3306/newsdb";
    String dbUser = "root";
    String dbPass = "";
    
    // Get Search/Filter Params
    String searchQuery = request.getParameter("search");
    String catFilter = request.getParameter("category");
    
    // Get User ID for Content-Based Filtering (Phase 5)
    Integer userId = (session.getAttribute("userId") != null) ? (Integer)session.getAttribute("userId") : 0;

    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>News Worldwide | Business Aggregator</title>
    
    <!-- Bootstrap 5 & FontAwesome -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root { --brand-red: #e74c3c; --dark-bg: #1a1a1a; --page-bg: #f4f7f6; --card-bg: #ffffff; --text-main: #2d3436; --text-muted: #636e72; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: var(--page-bg); color: var(--text-main); display: flex; flex-direction: column; min-height: 100vh; margin: 0; }
        .navbar { background: #ffffff !important; border-bottom: 2px solid var(--brand-red); padding: 12px 0; }
        .navbar-brand img { height: 50px; }
        .nav-link { font-weight: 700; text-transform: uppercase; font-size: 13px; color: var(--text-main) !important; }
        .nav-link:hover, .nav-link.active { color: var(--brand-red) !important; }
        .section-title { border-left: 5px solid var(--brand-red); padding-left: 15px; font-weight: 800; font-size: 26px; text-transform: uppercase; color: var(--text-main); }
        .search-container .form-control { border: 1px solid #ddd; border-radius: 5px 0 0 5px; }
        .search-container .btn-dark { background: var(--text-main); border-radius: 0 5px 5px 0; }
        .news-card { background-color: var(--card-bg); border: none; border-radius: 12px; overflow: hidden; box-shadow: 0 10px 25px rgba(0,0,0,0.05); transition: all 0.3s ease; height: 100%; display: flex; flex-direction: column; }
        .news-card:hover { transform: translateY(-8px); box-shadow: 0 15px 35px rgba(0,0,0,0.1); }
        .img-container { position: relative; height: 200px; background: #eee; }
        .img-container img { width: 100%; height: 100%; object-fit: cover; }
        .category-badge { position: absolute; top: 12px; left: 12px; background: var(--brand-red); color: white; padding: 4px 12px; font-size: 10px; font-weight: 700; text-transform: uppercase; border-radius: 4px; box-shadow: 0 4px 8px rgba(0,0,0,0.2); }
        .card-body { padding: 20px; flex-grow: 1; display: flex; flex-direction: column; }
        .card-title { font-size: 17px; font-weight: 800; color: #111; text-transform: uppercase; line-height: 1.3; margin-bottom: 10px; height: 44px; overflow: hidden; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; }
        .meta-info { font-size: 11px; color: var(--text-muted); margin-bottom: 12px; display: flex; align-items: center; border-bottom: 1px solid #eee; padding-bottom: 8px; }
        .card-text { font-size: 13px; color: var(--text-muted); line-height: 1.5; margin-bottom: 15px; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
        .btn-read-more { background: transparent; border: 2px solid var(--brand-red); color: var(--brand-red); border-radius: 50px; padding: 6px 20px; font-weight: 700; font-size: 12px; text-decoration: none; transition: 0.3s; text-align: center; width: 100%; }
        .btn-read-more:hover { background-color: var(--brand-red); color: #fff; }
        footer { background-color: var(--dark-bg); color: #bdc3c7; padding: 50px 0 20px; margin-top: auto; }
        footer h5 { color: #ffffff; font-weight: 700; text-transform: uppercase; margin-bottom: 20px; font-size: 15px; }
        footer a { color: #bdc3c7; text-decoration: none; font-size: 13px; transition: 0.3s; }
        footer a:hover { color: var(--brand-red); }
        .footer-bottom { border-top: 1px solid #2c3e50; margin-top: 30px; padding-top: 20px; font-size: 12px; }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg sticky-top shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="index.jsp"><img src="images/BLogo.png" alt="Logo"></a>
        <div class="collapse navbar-collapse" id="mainNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="CustomerHome.jsp">Home</a></li>
                <li class="nav-item"><a class="nav-link active" href="NewsWorldWide.jsp">News Worldwide</a></li>
                <li class="nav-item"><a class="nav-link" href="index.jsp?logout">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-5 mb-5">
    <div class="row align-items-center mb-5">
        <div class="col-md-7"><h2 class="section-title">Global Business Insights</h2></div>
        <div class="col-md-5">
            <form action="NewsWorldWide.jsp" method="GET" class="search-container">
                <div class="input-group">
                    <input type="text" name="search" class="form-control" placeholder="Search headlines..." value="<%= (searchQuery != null)?searchQuery:"" %>">
                    <button class="btn btn-dark" type="submit"><i class="fas fa-search"></i></button>
                </div>
            </form>
        </div>
    </div>

    <!-- News Grid -->
    <div class="row g-4">
    <%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(dbUrl, dbUser, dbPass);

        // 2. Build personalized Query (Phase 5: Content-Based Filtering)
        StringBuilder sql = new StringBuilder("SELECT n.*, IFNULL(ui.weight, 0) as pref_weight FROM news n ");
        sql.append("LEFT JOIN user_interests ui ON n.category = ui.category AND ui.user_id = ? ");
        sql.append("WHERE 1=1 ");
        
        if (searchQuery != null && !searchQuery.trim().isEmpty()) sql.append(" AND (n.title LIKE ? OR n.content LIKE ?) ");
        if (catFilter != null && !catFilter.trim().isEmpty()) sql.append(" AND n.category = ? ");
        
        // Priority: 1. User Interest Weight, 2. Newest Date
        sql.append(" ORDER BY pref_weight DESC, n.created_at DESC");

        pstmt = conn.prepareStatement(sql.toString());
        int idx = 1;
        pstmt.setInt(idx++, userId);
        
        if (searchQuery != null && !searchQuery.trim().isEmpty()) {
            String val = "%" + searchQuery.trim() + "%";
            pstmt.setString(idx++, val);
            pstmt.setString(idx++, val);
        }
        if (catFilter != null && !catFilter.trim().isEmpty()) pstmt.setString(idx++, catFilter.trim());

        rs = pstmt.executeQuery();
        boolean found = false;
        while (rs.next()) {
            found = true;
            int prefWeight = rs.getInt("pref_weight"); // This comes from our LEFT JOIN query
            String dateStr = new SimpleDateFormat("MMM dd, yyyy").format(rs.getTimestamp("created_at"));
            int sScore = rs.getInt("sentiment_score");
    %>
            <div class="col-md-4 col-sm-6">
                <div class="card news-card" style="<%= prefWeight > 5 ? "border: 1.5px solid #d63031 !important;" : "" %>">
                    <div class="img-container">
                        <div class="category-badge"><%= rs.getString("category") %></div>
                        
                        <%-- VISUAL UI REFLECTION OF INTEREST --%>
		                <% if(prefWeight > 5) { %>
		                    <div style="position:absolute; top:12px; right:12px; background:#2c3e50; color:white; padding:4px 10px; font-size:9px; font-weight:800; border-radius:4px; z-index:5;">
		                        <i class="fas fa-star text-warning me-1"></i> RECOMMENDED
		                    </div>
		                <% } %>
                        
                        <a href="ReadNews.jsp?id=<%= rs.getInt("id") %>">
					        <img src="uploads/<%= rs.getString("image") %>" 
					             onerror="this.src='images/default_news.png'" 
					             style="cursor: pointer;">
					    </a>
                    </div>
                    
                    <div class="card-body">
                    	 <%-- SHOWING WEIGHT FOR TRANSPARENCY (OPTIONAL) --%>
		                <% if(prefWeight > 0) { %>
		                   <div class="text-muted mb-2" style="font-size: 10px; font-weight: 700;">
		                       <i class="fas fa-user-check text-primary"></i> BASED ON YOUR INTERESTS
		                   </div>
		                <% } %>
		                
                        <div class="meta-info">
                            <span><i class="far fa-calendar-alt me-1"></i> <%= dateStr %></span>
						    <% if(sScore > 2) { %>
		                        <span class="text-success fw-bold ms-auto"><i class="fas fa-arrow-trend-up me-1"></i> Bullish</span>
		                    <% } else if(sScore < 2 && sScore >= 0) { %>
		                        <span class="text-danger fw-bold ms-auto"><i class="fas fa-arrow-trend-down me-1"></i> Bearish</span>
		                    <% } else { %>
		                        <span class="text-secondary fw-bold ms-auto"><i class="fas fa-minus me-1"></i> Neutral</span>
		                    <% } %>
						</div>
                        <h5 class="card-title"><%= rs.getString("title") %></h5>
                        <p class="card-text"><%= rs.getString("short_desc") %></p>
                        <div class="mt-auto">
                            <a href="ReadNews.jsp?id=<%= rs.getInt("id") %>" class="btn btn-read-more">READ ARTICLE</a>
                        </div>
                    </div>
                </div>
            </div>
    <% 
        } 
        if (!found) out.println("<div class='col-12 text-center py-5'><h4 class='text-muted'>No news matching your criteria.</h4></div>");
    } catch (Exception e) { out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>"); } 
    finally { if (rs != null) rs.close(); if (pstmt != null) pstmt.close(); if (conn != null) conn.close(); }
    %>
    </div>
</div>

<footer>
    <div class="container">
        <div class="row">
            <div class="col-md-5 mb-4">
                <h5>EduMap Business</h5>
                <p class="small pe-5">The global leader in business news aggregation. We use AI and NLP to bring you the most relevant market insights, analyzed for sentiment and personalized for your portfolio.</p>
            </div>
            <div class="col-md-3 mb-4">
                <h5>Quick Links</h5>
                <ul class="list-unstyled">
                    <li><a href="CustomerHome.jsp">Dashboard</a></li>
                    <li><a href="./AllNews.jsp?category=Electrification">Market Analysis</a></li>
                    <li><a href="#">Contact Support</a></li>
                </ul>
            </div>
            <div class="col-md-4">
                <h5>Stay Updated</h5>
                <div class="input-group mb-3">
                    <input type="text" class="form-control bg-dark border-secondary text-white" placeholder="Email Address">
                    <button class="btn btn-danger" type="button">Join</button>
                </div>
                <div class="mt-3">
                    <a href="#" class="me-3"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" class="me-3"><i class="fab fa-twitter"></i></a>
                    <a href="#"><i class="fab fa-linkedin-in"></i></a>
                </div>
            </div>
        </div>
        <div class="footer-bottom text-center">
            &copy; 2026 Business News Aggregator. All Rights Reserved.
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>