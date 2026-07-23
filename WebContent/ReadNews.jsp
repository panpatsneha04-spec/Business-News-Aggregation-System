<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*, java.io.*, java.text.SimpleDateFormat" %>
<%
    // 1. Database Connection Configuration
    String dbUrl = "jdbc:mysql://localhost:3306/newsdb";
    String dbUser = "root";
    String dbPass = "";
    
    Connection conn = null;
    ResultSet rs = null;
    ResultSet rsComm = null;
    
    // News Variables
    int newsId = 0;
    String title="News Not Found", category="", keywords="", shortDesc="", content="", mainImg="", galleryImgs="", linkUrl="", linkText="", createdAt="";
    int userInterestWeight = 0; 
    int readTime = 1;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(dbUrl, dbUser, dbPass);

        // 2. Get News ID from URL
        String idParam = request.getParameter("id");
        if(idParam != null) {
            newsId = Integer.parseInt(idParam);
            
         // Increase view count
            PreparedStatement pstView = conn.prepareStatement(
                "UPDATE news SET views = views + 1 WHERE id = ?"
            );
            pstView.setInt(1, newsId);
            pstView.executeUpdate(); 
            
            // 3. Fetch News Details
            PreparedStatement pstmt = conn.prepareStatement("SELECT * FROM news WHERE id = ?");
            pstmt.setInt(1, newsId);
            rs = pstmt.executeQuery();
            
            if(rs.next()) {
                title = rs.getString("title");
                category = rs.getString("category");
                keywords = rs.getString("keywords");
                shortDesc = rs.getString("short_desc");
                content = rs.getString("content");
                mainImg = rs.getString("image");
                galleryImgs = rs.getString("gallery_images");
                linkUrl = rs.getString("link_url");
                linkText = rs.getString("link_text");
                createdAt = new SimpleDateFormat("MMMM dd, yyyy").format(rs.getTimestamp("created_at"));

                // Calculate Read Time
                if(content != null) {
                    int wordCount = content.trim().split("\\s+").length;
                    readTime = (int) Math.ceil(wordCount / 200.0);
                }

                // --- PHASE 5: TRACK USER INTEREST (SMART FILTERING) ---
                //int userInterestWeight = 0; // To store weight for UI display
			    try {
	                Object userObj = session.getAttribute("userId"); 
	                if (userObj != null && category != null) {
	                    int currentUserId = Integer.parseInt(userObj.toString());
	                    
	                    // Logic to update weight (You already have this)
	                    String trackSql = "INSERT INTO user_interests (user_id, category, weight) VALUES (?, ?, 1) ON DUPLICATE KEY UPDATE weight = weight + 1";
	                    PreparedStatement pstmtTrack = conn.prepareStatement(trackSql);
	                    pstmtTrack.setInt(1, currentUserId);
	                    pstmtTrack.setString(2, category);
	                    pstmtTrack.executeUpdate();
	
	                    // FETCH THE UPDATED WEIGHT for the UI
	                    PreparedStatement pstmtGetWeight = conn.prepareStatement("SELECT weight FROM user_interests WHERE user_id = ? AND category = ?");
	                    pstmtGetWeight.setInt(1, currentUserId);
	                    pstmtGetWeight.setString(2, category);
	                    ResultSet rsWeight = pstmtGetWeight.executeQuery();
	                    if(rsWeight.next()) {
	                        // THIS LINE ASSIGNS THE VALUE TO THE VARIABLE
	                        userInterestWeight = rsWeight.getInt("weight"); 
	                    }
	                }
	            } catch (Exception e) { System.out.println("Tracking Error: " + e.getMessage()); 
                    System.out.println("Interest Tracking Skipped: " + e.getMessage());
                }
            } else {
                response.sendRedirect("NewsWorldWide.jsp");
                return;
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= title %> | Global Auto Insight</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root { --accent-color: #e74c3c; --bg-color: #f8f9fa; --card-bg: #ffffff; }
        body { background-color: var(--bg-color); font-family: 'Segoe UI', sans-serif; display: flex; flex-direction: column; min-height: 100vh; }
        .navbar { background: white; border-bottom: 1px solid #eee; padding: 15px 0; }
        .main-article-wrapper { max-width: 1100px; margin: 40px auto; background: white; border-radius: 12px; box-shadow: 0 10px 30px rgba(0,0,0,0.05); flex: 1; padding-bottom: 40px;}
        .article-header { padding: 50px 60px 20px; text-align: center; }
        .article-title { font-weight: 800; font-size: 2.4rem; color: #111; margin-bottom: 20px; }
        .article-meta { color: #888; font-size: 0.95rem; border-top: 1px solid #f0f0f0; border-bottom: 1px solid #f0f0f0; padding: 15px 0; display: flex; justify-content: center; gap: 20px; }
        .featured-image-container { text-align: center; padding: 20px; }
        .featured-image { max-width: 100%; height: auto; max-height: 500px; border-radius: 10px; }
        .article-body { padding: 30px 60px; line-height: 1.8; font-size: 1.15rem; color: #333; text-align: justify; }
        .summary-card { background: #fffcfc; border-left: 5px solid var(--accent-color); padding: 25px; margin-bottom: 30px; border-radius: 5px; box-shadow: 0 4px 10px rgba(0,0,0,0.02); }
        .review-wrapper { background: #fdfdfd; border-top: 1px solid #eee; padding: 50px 60px; }
        .review-bubble { background: white; border: 1px solid #eee; border-radius: 10px; padding: 20px; margin-bottom: 20px; }
    
    	/* Styling for the Tags Section */
		.tags-container {
		    display: flex;
		    align-items: center;
		    flex-wrap: wrap;
		    gap: 8px;
		    margin-top: 20px;
		    padding-top: 15px;
		    border-top: 1px solid #eee;
		}
		
		/* Centered and Compact Tags Section */
		.tags-wrapper {
		    display: flex;
		    justify-content: center; /* Centers the tags horizontally */
		    align-items: center;
		    flex-wrap: wrap;
		    gap: 10px;
		    margin-top: -5px;      /* Moves it up closer to the meta info */
		    margin-bottom: 25px;   /* Space before the image */
		    width: 100%;
		}
		
		.tags-label {
		    font-weight: 800;
		    font-size: 12px;
		    text-transform: uppercase;
		    color: #888;
		    letter-spacing: 1px;
		}
		
		.tag-badge {
		    background-color: #ffffff;
		    color: #333;
		    border: 1px solid #e0e0e0;
		    padding: 4px 14px;
		    border-radius: 4px;
		    font-size: 12px;
		    font-weight: 700;
		    box-shadow: 0 2px 4px rgba(0,0,0,0.02);
		    transition: 0.2s;
		}
		
		.tag-badge:hover {
		    background-color: #f8f9fa;
		    border-color: #d63031; /* Accent color on hover */
		    color: #d63031;
		}
		
		/* Styling for the Summary Content */
		/* Animation for "item by item" appearance */
		.animate-item {
		    opacity: 0;
		    transform: translateX(-10px);
		    animation: slideIn 0.4s ease forwards;
		}
		
		.animate-item:nth-child(1) { animation-delay: 0.1s; }
		.animate-item:nth-child(2) { animation-delay: 0.2s; }
		.animate-item:nth-child(3) { animation-delay: 0.3s; }
		.animate-item:nth-child(4) { animation-delay: 0.4s; }
		
		@keyframes slideIn {
		    to { opacity: 1; transform: translateX(0); }
		}
		
		/* Scrollbar for longer summaries */
		#aiSummaryModal .modal-body {
		    max-height: 65vh;
		    overflow-y: auto;
		}
		
		.bg-primary-soft {
		    background-color: rgba(13, 110, 253, 0.1);
		}
		
		.summary-content li {
		    animation: fadeIn 0.5s ease forwards;
		    opacity: 0;
		}
		
		/* Delay for each bullet point animation */
		.summary-content li:nth-child(1) { animation-delay: 0.1s; }
		.summary-content li:nth-child(2) { animation-delay: 0.2s; }
		.summary-content li:nth-child(3) { animation-delay: 0.3s; }
		
		@keyframes fadeIn {
		    from { opacity: 0; transform: translateY(10px); }
		    to { opacity: 1; transform: translateY(0); }
		}
    </style>
</head>
<body>

<nav class="navbar sticky-top">
    <div class="container">
        <a class="navbar-brand" href="CustomerHome.jsp"><img src="images/BLogo.png" height="50"></a>
        <a href="NewsWorldWide.jsp" class="btn btn-outline-secondary btn-sm rounded-pill"><i class="fa fa-arrow-left"></i> Back to News</a>
    </div>
</nav>

<div class="main-article-wrapper">
    <header class="article-header">
	    <%-- INTEREST METER UI --%>
	    <% if(userInterestWeight > 0) { %>
	        <div class="mb-3">
	            <span class="badge rounded-pill bg-dark py-2 px-3" style="font-size: 0.75rem; letter-spacing: 1px; border: 1px solid #d63031;">
	                <i class="fas fa-chart-line text-danger me-1"></i> 
	                YOUR ENGAGEMENT: 
	                <span class="text-white">
	                    <%= userInterestWeight < 5 ? "LOW" : (userInterestWeight < 15 ? "MEDIUM" : "HIGH") %>
	                </span>
	            </span>
	        </div>
	    <% } %>
 
        <h1 class="article-title"><%= title %></h1>
        
        <div class="article-meta">
            <span><i class="far fa-calendar"></i> <%= createdAt %></span>
            <span><i class="far fa-clock"></i> <%= readTime %> min read</span>
            <span><i class="far fa-user"></i> Editorial Team</span>
        </div>
    </header>

	<!-- TAGS SECTION -->
	<!-- CENTERED TAGS SECTION -->
	<div class="tags-wrapper">
	    <span class="tags-label">
	        <i class="fas fa-tags"></i> TAGS:
	    </span>
	
	    <%
	        if (keywords != null && !keywords.trim().isEmpty()) {
	            // Split keywords by comma
	            String[] tagArray = keywords.split(",");
	            for (String tag : tagArray) {
	                String trimmedTag = tag.trim();
	                if (!trimmedTag.isEmpty()) {
	    %>
	                <span class="tag-badge">#<%= trimmedTag %></span>
	    <%
	                }
	            }
	        } else {
	    %>
	            <span class="text-muted small">General</span>
	    <%
	        }
	    %>
	</div>

    <!-- IMAGE DISPLAY -->
    <% 
        String uploadPath = getServletContext().getRealPath("/") + "uploads/";
        List<String> images = new ArrayList<String>();
        if(galleryImgs != null && !galleryImgs.isEmpty()){
            for(String s : galleryImgs.split(",")) if(new File(uploadPath + s.trim()).exists()) images.add(s.trim());
        }
        if(images.isEmpty() && mainImg != null && new File(uploadPath + mainImg.trim()).exists()) images.add(mainImg.trim());
    %>

    <div class="featured-image-container">
        <% if(!images.isEmpty()) { %>
            <img src="uploads/<%= images.get(0) %>" class="featured-image shadow-sm">
        <% } %>
    </div>

    <div class="article-body">
        <div class="summary-card">
            <h6 class="fw-bold text-uppercase text-danger mb-3">Quick Overview</h6>
            <div style="font-size: 1rem; color: #555;"><%= shortDesc %></div>
        </div>
        
        <div class="content-main">
            <%= content != null ? content.replace("\n", "<br>") : "" %>
        </div>

        <% if(linkUrl != null && !linkUrl.isEmpty()) { %>
            <!-- Action Buttons Row -->
			<div class="mt-5 mb-5 d-flex flex-column flex-md-row justify-content-center align-items-center gap-3">
			    
			    <!-- Left Button: Official Source -->
			    <% if(linkUrl != null && !linkUrl.isEmpty()) { %>
			        <a href="<%= linkUrl %>" target="_blank" class="btn btn-dark btn-lg px-4 rounded-pill shadow-sm">
			            <i class="fas fa-external-link-alt me-2 text-danger"></i>
			            <%= (linkText != null && !linkText.isEmpty()) ? linkText : "Visit Official Source" %>
			        </a>
			    <% } %>
			</div>
        <% } %><br>
        		<!-- Right Button: Smart Summary -->
			    <button class="btn btn-outline-primary btn-lg rounded-pill shadow-sm px-4" data-bs-toggle="modal" data-bs-target="#aiSummaryModal">
			        <i class="fas fa-magic me-2"></i> View Smart Summary
			    </button> 
    </div>

    <!-- COMMENTS -->
    <div class="review-wrapper">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h4 class="fw-bold">Reader Discussions</h4>
            <button class="btn btn-danger rounded-pill px-4" data-bs-toggle="modal" data-bs-target="#reviewModal">Post Comment</button>
        </div>

        <div class="comment-list">
            <%
                try {
                    PreparedStatement psComm = conn.prepareStatement("SELECT * FROM feedback WHERE news_id = ? ORDER BY id DESC");
                    psComm.setInt(1, newsId);
                    rsComm = psComm.executeQuery();
                    while(rsComm.next()){
            %>
                <div class="review-bubble">
                    <div class="d-flex align-items-center mb-2">
                        <div class="bg-primary text-white rounded-circle d-flex align-items-center justify-content-center me-2" style="width:35px; height:35px; font-size: 14px;">
                            <%= rsComm.getString("user_name").substring(0,1).toUpperCase() %>
                        </div>
                        <span class="fw-bold"><%= rsComm.getString("user_name") %></span>
                        <small class="text-muted ms-auto"><%= new SimpleDateFormat("dd MMM, yyyy").format(rsComm.getTimestamp("created_at")) %></small>
                    </div>
                    <p class="text-muted mb-0"><%= rsComm.getString("message") %></p>
                </div>
            <% } } catch(Exception e){} %>
        </div>
    </div>
</div>

<!-- Modal -->
<div class="modal fade" id="reviewModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0 shadow">
            <form action="FeedbackServlet" method="POST">
                <div class="modal-body p-4">
                    <h5 class="fw-bold mb-3">Join the discussion</h5>
                    <input type="hidden" name="news_id" value="<%= newsId %>">
                    <div class="mb-3">
                        <label class="small fw-bold">Your Display Name</label>
                        <input type="text" name="reviewer_name" class="form-control" value="<%= session.getAttribute("name") != null ? session.getAttribute("name") : "" %>" readonly style="cursor: not-allowed;">
                    </div>
                    <div class="mb-3">
                        <label class="small fw-bold">Comment</label>
                        <textarea name="review_message" class="form-control" rows="4" required></textarea>
                    </div>
                    <button type="submit" class="btn btn-danger w-100 py-2 fw-bold">Submit Review</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Smart Summary Modal -->
<!-- Expanded Smart Summary Modal -->
<div class="modal fade" id="aiSummaryModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content border-0 shadow-lg" style="border-radius: 20px;">
            
            <!-- AI Gradient Header -->
            <div class="modal-header border-0 text-white" style="background: linear-gradient(135deg, #1a1a1a 0%, #343a40 100%); border-radius: 20px 20px 0 0; padding: 25px;">
                <div class="d-flex align-items-center">
                    <div class="rounded-circle bg-primary d-flex align-items-center justify-content-center me-3" style="width: 40px; height: 40px;">
                        <i class="fas fa-robot text-white"></i>
                    </div>
                    <div>
                        <h5 class="modal-title fw-bold mb-0">Executive Briefing</h5>
                        <small class="opacity-75">AI-Powered Business Intelligence</small>
                    </div>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            
            <div class="modal-body p-4 bg-light">
                <!-- 1. Header Information -->
                <div class="row g-3 mb-4">
                    <div class="col-md-8">
                        <h4 class="fw-bold text-dark mb-1"><%= title %></h4>
                        <span class="badge bg-white text-primary border px-3 py-2 rounded-pill shadow-sm">
                            <i class="fas fa-layer-group me-1"></i> Sector: <%= category %>
                        </span>
                    </div>
                    <div class="col-md-4 text-md-end">
                        <!-- Engagement Meter reflected here too -->
                        <div class="p-2 bg-white rounded border shadow-sm text-center">
                            <small class="text-muted d-block mb-1" style="font-size: 10px; font-weight: 800;">YOUR INTEREST</small>
                            <span class="fw-bold text-dark"><%= userInterestWeight < 5 ? "NOVICE" : (userInterestWeight < 15 ? "INTERMEDIATE" : "EXPERT") %></span>
                        </div>
                    </div>
                </div>

                <hr class="my-4" style="opacity: 0.1;">

                <!-- 2. The Core Insights (Longer Content) -->
                <div class="summary-content">
                    <h6 class="fw-bold text-uppercase text-muted mb-3" style="font-size: 11px; letter-spacing: 1.5px;">
                        <i class="fas fa-list-ul me-2 text-primary"></i> Primary Takeaways
                    </h6>
                    <div class="row g-3">
                        <% 
                        if(shortDesc != null && !shortDesc.trim().isEmpty()) {
                            String[] lines = shortDesc.split("\n");
                            for(String line : lines) {
                                if(!line.trim().isEmpty()) { %>
                                    <div class="col-12 animate-item">
                                        <div class="bg-white p-3 rounded border-start border-primary border-4 shadow-sm h-100">
                                            <p class="mb-0 text-secondary" style="font-size: 1.05rem; line-height: 1.5;">
                                                <%= line.trim() %>
                                            </p>
                                        </div>
                                    </div>
                        <%      }
                            }
                        } %>
                    </div>
                </div>

                <!-- 3. AI Generated "Strategic Outlook" (New Section) -->
                <div class="mt-4 p-4 rounded-4" style="background: #eef2ff; border: 1px solid #d0d7de;">
                    <h6 class="fw-bold text-dark mb-2">
                        <i class="fas fa-lightbulb text-warning me-2"></i> Strategic Outlook
                    </h6>
                    <p class="text-secondary mb-0" style="font-size: 0.95rem; line-height: 1.6;">
                        This news regarding <strong><%= category %></strong> indicates a significant movement in the industry. 
                        Based on the current data, market sentiment remains focused on <strong><%= keywords != null ? keywords : "emerging trends" %></strong>. 
                        Professionals should monitor these developments closely as they may influence future policy or investment decisions.
                    </p>
                </div>
            </div>

            <div class="modal-footer border-0 bg-white" style="border-radius: 0 0 20px 20px;">
                <div class="me-auto">
                    <span class="text-muted small"><i class="fas fa-shield-alt me-1"></i> Verified by EduMap Intelligence</span>
                </div>
                <button type="button" class="btn btn-dark rounded-pill px-4 fw-bold" data-bs-dismiss="modal">Finished Reading</button>
            </div>
        </div>
    </div>
</div>

<footer class="bg-dark text-white py-4 mt-auto">
    <div class="container text-center"><small>&copy; 2026 Global Auto Insight. All Rights Reserved.</small></div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>