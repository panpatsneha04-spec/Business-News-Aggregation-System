<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.database.ConnectionProvider" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Business News Aggregator | Dashboard</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <!-- CSS Dependencies -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    
    <style>
        :root {
            --primary-color: #4e73df;
            --secondary-color: #224abe;
            --accent-color: #f8f9fc;
            --text-dark: #2c3e50;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f4f7f6;
            color: var(--text-dark);
        }

        /* Navbar Styling */
        .navbar {
            background: rgba(255, 255, 255, 0.9) !important;
            backdrop-filter: blur(10px);
            padding: 15px 0;
            border-bottom: 1px solid #eee;
        }

        /* Hero & Profile Section */
        .hero-section {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            padding: 80px 0;
            color: white;
            border-radius: 0 0 50px 50px;
            margin-bottom: -50px;
        }

        .profile-card {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            border: 1px solid rgba(255, 255, 255, 0.3);
            text-align: center;
        }

        .profile-img {
            width: 140px;
            height: 140px;
            border-radius: 50%;
            border: 5px solid white;
            object-fit: cover;
            box-shadow: 0 10px 20px rgba(0,0,0,0.2);
            margin-bottom: 15px;
        }

        /* Filter Box */
        .filter-container {
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            margin-top: -40px;
        }

        .form-select, .btn-filter {
            height: 50px;
            border-radius: 10px;
        }

        .btn-filter {
            background-color: var(--primary-color);
            color: white;
            border: none;
            padding: 0 30px;
            font-weight: 600;
            transition: 0.3s;
        }

        .btn-filter:hover {
            background-color: var(--secondary-color);
            transform: translateY(-2px);
        }

        /* Dashboard Cards */
        .dashboard-card {
            background: white;
            border-radius: 20px;
            padding: 40px 20px;
            text-align: center;
            border: none;
            transition: 0.4s;
            height: 100%;
        }

        .dashboard-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
        }

        .icon-box {
            width: 80px;
            height: 80px;
            background: var(--accent-color);
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            font-size: 30px;
            color: var(--primary-color);
        }

        /* Footer */
        .footer-bottom {
            background: #fff;
            padding: 30px 0;
            border-top: 1px solid #eee;
            margin-top: 80px;
        }
        
        /* Chatbot Container */
	    :root {
	        --primary-color: #1a73e8; /* Professional Blue */
	        --bot-bg: #f1f3f4;
	        --user-bg: #1a73e8;
	    }
	
	    #chatbot-wrapper {
	        position: fixed !important;
	        bottom: 25px !important;
	        right: 25px !important;
	        z-index: 999999 !important;
	        font-family: Arial, sans-serif;
	    }
	
	    /* Floating Robot Button */
	    .bot-toggle-btn {
	        width: 60px !important;
	        height: 60px !important;
	        background: #0d6efd !important;
	        color: white !important;
	        border-radius: 50% !important;
	        border: none !important;
	        cursor: pointer !important;
	        box-shadow: 0 5px 15px rgba(0,0,0,0.3) !important;
	        display: flex !important;
	        align-items: center !important;
	        justify-content: center !important;
	    }
	
	    /* The Chat Window */
	    #chat-window {
	        display: none; 
	        width: 330px;
	        height: 480px;
	        background: white;
	        border-radius: 15px;
	        box-shadow: 0 10px 30px rgba(0,0,0,0.2);
	        position: absolute;
	        bottom: 80px;
	        right: 0;
	        overflow: hidden;
	        flex-direction: column;
	        border: 1px solid #ddd;
	    }
	
	    /* Messages Area */
	    #chat-body {
	        flex: 1;
	        padding: 15px;
	        overflow-y: auto;
	        background: #f8f9fa;
	        display: flex;
	        flex-direction: column;
	        gap: 10px;
	    }
	
	    /* Message Bubbles */
	    .msg-user { align-self: flex-end; background: #0d6efd; color: white; padding: 8px 12px; border-radius: 15px 15px 0 15px; font-size: 13px; max-width: 85%; }
	    .msg-bot { align-self: flex-start; background: #fff; color: #333; padding: 8px 12px; border-radius: 15px 15px 15px 0; font-size: 13px; max-width: 85%; border: 1px solid #eee; }
	
	    /* Footer / Input Area - FIXED LAYOUT */
	    .chat-footer { 
	        padding: 10px; 
	        background: white; 
	        border-top: 1px solid #eee; 
	        display: flex !important; /* Ensure it stays a row */
	        align-items: center;
	        gap: 10px; 
	    }
	    
	    #chat-input { 
	        flex: 1; /* This takes remaining space */
	        border: 1px solid #ddd; 
	        border-radius: 20px; 
	        padding: 8px 15px; 
	        outline: none; 
	        font-size: 14px; 
	    }
	
	    #send-msg-btn { 
	        background: #0d6efd !important; 
	        color: white !important; 
	        border: none !important; 
	        width: 40px !important; 
	        height: 40px !important; 
	        min-width: 40px !important; /* Prevents button from shrinking */
	        border-radius: 50% !important; 
	        cursor: pointer !important; 
	        display: flex !important; 
	        align-items: center !important; 
	        justify-content: center !important; 
	    }
	    
	    .msg-bot a {
		    color: #0d6efd !important;
		    text-decoration: underline !important;
		    word-break: break-word;
		}
		
		.msg-bot b {
		    color: #333;
		}
		
		
		.welcome-card{
    background:#ffffff;
    border-radius:18px;
    padding:12px;
    max-width:280px;
    box-shadow:0 2px 10px rgba(0,0,0,0.08);
}

.welcome-text{
    font-size:13px;
    color:#444;
    line-height:1.5;
    margin-bottom:12px;
}

.quick-actions{
    display:flex;
    flex-wrap:wrap;
    gap:8px;
}

.quick-btn{
    background:#fff;
    border:1.5px solid #0d6efd;
    color:#0d6efd;
    border-radius:20px;
    padding:8px 14px;
    font-size:12px;
    cursor:pointer;
    transition:0.3s;
}

.quick-btn:hover{
    background:#0d6efd;
    color:#fff;
}
	    
	    #send-msg-btn:hover { background: #0b5ed7 !important; }
    </style>
</head>
<body>

<%
    // Alerts Logic
    if(request.getParameter("login")!=null) out.println("<script>alert('Welcome to Business News Aggregator!')</script>");
    if(request.getParameter("Insert")!=null) out.println("<script>alert('Feedback Added!')</script>");
%>

    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg sticky-top">
        <div class="container">
            <a class="navbar-brand" href="CustomerHome.jsp">
                <img src="images/BLogo.png" height="60" alt="EduMap Logo">
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navMenu">
                <ul class="navbar-nav ms-auto fw-bold">
                    <li class="nav-item"><a class="nav-link px-3" href="CustomerHome.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link px-3" href="Profile.jsp">Profile</a></li>
                    <li class="nav-item">
					    <a class="nav-link px-3" href="#" data-bs-toggle="modal" data-bs-target="#generalFeedbackModal">
					        <i class="fas fa-comment-alt me-1 small text-primary"></i> Feedback
					    </a>
					</li>
                    <li class="nav-item"><a class="btn btn-outline-danger btn-sm ms-lg-3" href="index.jsp?logout">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <header class="hero-section">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6 mb-5 mb-lg-0">
                    <div class="profile-card animate__animated animate__fadeInLeft">
                        <%
						    String email = (session.getAttribute("email") != null) ? session.getAttribute("email").toString() : "";
						    String name = (session.getAttribute("name") != null) ? session.getAttribute("name").toString() : "User";
						    
						    Connection con = ConnectionProvider.getConnection();
						    PreparedStatement ps = con.prepareStatement("select file_name from customer_details where email=? AND status='Active'");
						    ps.setString(1, email);
						    ResultSet rs = ps.executeQuery();
						    
						    // FIX 1: Only store the file name, not the path
						    String pImage = "people.png"; 
						    
						    if(rs.next()) {
						        String dbFile = rs.getString("file_name");
						        // FIX 2: Ensure the database value isn't null or empty
						        if(dbFile != null && !dbFile.trim().equals("")) {
						            pImage = dbFile;
						        }
						    }
						%>
						
						<!-- FIX 3: Combine path and dynamic file name correctly -->
						<div class="text-center mb-3">
						    <img src="ProfilePic/<%=pImage%>" class="profile-img" alt="Profile" 
						         style="width: 130px; height: 130px; border-radius: 50%; border: 3px solid white; object-fit: cover;">
						</div>
						
						<h2 class="fw-bold">Welcome, <%=name%>......!</h2>
                        <p class="opacity-75">Your personal EduMap News Aggregator</p>
                    </div>
                </div>
                <div class="col-lg-6 text-center animate__animated animate__fadeInRight">
                    <img src="img/analytics.png" class="img-fluid" style="max-height: 300px;width:500px;border-radius:10px;" alt="Banner">
                </div>
            </div>
        </div>
    </header>
	<br><br>
    <!-- Search & Filter Bar -->
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-10">
                <div class="filter-container">
                    <form action="NewsWorldWide.jsp" method="GET" class="row g-3 align-items-center">
                        <div class="col-md-3">
                            <h5 class="mb-0 fw-bold text-primary"><i class="fa fa-filter me-2"></i>Quick Filter</h5>
                        </div>
                        <div class="col-md-6">
                            <select name="category" class="form-select">
                                <option value="">-- Explore All Categories --</option>
                                <%
                                    try {
                                        Statement stmt = con.createStatement();
                                        ResultSet rsCat = stmt.executeQuery("SELECT DISTINCT category FROM news ORDER BY category ASC");
                                        while(rsCat.next()) {
                                            String catName = rsCat.getString("category");
                                            out.println("<option value='" + catName + "'>" + catName + "</option>");
                                        }
                                    } catch(Exception e) { e.printStackTrace(); }
                                %>
                            </select>
                        </div>
                        <div class="col-md-3">
                            <button type="submit" class="btn btn-filter w-100"><i class="fa fa-search me-2"></i> Find News</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <!-- Dashboard Content -->
    <section class="container mt-5 pt-5">
        <div class="text-center mb-5">
            <h2 class="fw-bold">Your Dashboard</h2>
            <p class="text-muted">Explore the latest educational trends and updates</p>
        </div>

        <div class="row g-4">
            <!-- Card 1 -->
            <div class="col-md-4">
                <div class="dashboard-card shadow-sm">
                    <div class="icon-box"><i class="fa fa-search"></i></div>
                    <h5 class="fw-bold">Explore Stories</h5>
                    <p class="text-muted small">Inquire, chat, or apply to educational listings in just a few clicks.</p>
                    <a href="./AllNews.jsp" class="btn btn-sm btn-link text-primary fw-bold">Explore Now &rarr;</a>
                </div>
            </div>
            <!-- Card 2 -->
            <div class="col-md-4">
                <div class="dashboard-card shadow-sm border-primary" style="border-top: 4px solid var(--primary-color) !important;">
                    <div class="icon-box"><i class="fa fa-book-open"></i></div>
                    <h5 class="fw-bold">Reader View</h5>
                    <p class="text-muted small">A clean, focused interface for reading your saved educational news.</p>
                    <a href="ReadNews.jsp?id=2" class="btn btn-sm btn-link text-primary fw-bold">Read News &rarr;</a>
                </div>
            </div>
            <!-- Card 3 -->
            <div class="col-md-4">
                <div class="dashboard-card shadow-sm">
                    <div class="icon-box"><i class="fa fa-map-marked-alt"></i></div>
                    <h5 class="fw-bold">Find by Location</h5>
                    <p class="text-muted small">Discover local education events and news near you using our map.</p>
                    <a href="https://www.google.com/maps/" target="_blank" class="btn btn-sm btn-link text-primary fw-bold">Open Map &rarr;</a>
                </div>
            </div>
        </div>
    </section>

    <!-- Video Section -->
    <section class="container mt-5 py-5 text-center">
        <h2 class="fw-bold mb-4">News Exploration Made Easy</h2>
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="ratio ratio-16x9 shadow-lg rounded-4 overflow-hidden">
                    <video controls poster="img/Frame3.png">
                        <source src="img/3mb.mp4" type="video/mp4"> 
                    </video>
                </div>
            </div>
        </div>
    </section>
    
   <!-- Floating Feedback Button (Bottom Left) -->
	<div style="position:fixed; bottom:20px; left:20px; z-index:1000;">
	    <button class="btn btn-dark rounded-pill shadow-lg px-4 py-2" data-bs-toggle="modal" data-bs-target="#generalFeedbackModal">
	        <i class="fas fa-comment-alt me-2 text-warning"></i> Feedback
	    </button>
	</div>
	
	<!-- Feedback Pop-up Modal -->
	<div class="modal fade" id="generalFeedbackModal" tabindex="-1" aria-hidden="true">
	    <div class="modal-dialog modal-dialog-centered">
	        <div class="modal-content border-0 shadow-lg" style="border-radius: 15px;">
	            <div class="modal-header bg-dark text-white" style="border-radius: 15px 15px 0 0;">
	                <h5 class="modal-title fw-bold"><i class="fas fa-edit me-2"></i>Your Valuable Feedback</h5>
	                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
	            </div>
	            <form action="FeedbackServlet" method="POST">
	                <div class="modal-body p-4">
	                    <input type="hidden" name="news_id" value="0">
	                    <input type="hidden" name="redirect_url" value="CustomerHome.jsp">
	                    
	                    <p class="text-muted small mb-4">We value your suggestions to improve the EduMap Aggregator experience.</p>
	                    
	                    <!-- Automatically populated name field -->
	                    <div class="mb-3">
	                        <label class="form-label small fw-bold">Full Name</label>
	                        <input type="text" name="reviewer_name" class="form-control bg-light" 
	                               value="<%= session.getAttribute("name") != null ? session.getAttribute("name") : "" %>" 
	                               readonly style="cursor: not-allowed;">
	                    </div>
	                    
	                    <div class="mb-1">
	                        <label class="form-label small fw-bold">Message</label>
	                        <textarea name="review_message" class="form-control" rows="4" placeholder="How can we improve?" required></textarea>
	                    </div>
	                </div>
	                <div class="modal-footer border-0 pb-4 px-4">
	                    <button type="button" class="btn btn-light rounded-pill px-4" data-bs-dismiss="modal">Cancel</button>
	                    <button type="submit" class="btn btn-primary rounded-pill px-4 fw-bold shadow-sm">Submit Feedback</button>
	                </div>
	            </form>
	        </div>
	    </div>
	</div>
	
	<!-- Floating Chatbot UI -->
	<div id="chatbot-wrapper">
	    <!-- Floating Button -->
	    <button class="bot-toggle-btn" onclick="toggleChatWindow()">
	        <i class="fas fa-robot fa-2x"></i>
	    </button>
	
	    <!-- The Window -->
	    <div id="chat-window">
	        <!-- Header -->
	        <div style="background:#0d6efd; color:white; padding:15px; display:flex; justify-content:space-between; align-items:center;">
	            <span style="font-weight:bold;"><i class="fas fa-newspaper me-2"></i> Business News Assistant</span>
	            <i class="fas fa-times" style="cursor:pointer" onclick="toggleChatWindow()"></i>
	        </div>
	
	        <!-- Body -->
	        <!-- <div id="chat-body">
	            <div class="msg-bot">Hello! I'm your News Assistant. Ask me about a News Article (e.g., "Apple news")!</div>
	        </div> -->
	        <div id="chat-body">

    <div class="msg-bot welcome-card">

        <div class="welcome-text">
            👋 Hi, I am your Business News Assistant.<br>
            Here are some things I can help you with:
        </div>

        <div class="quick-actions">

            <button class="quick-btn"
                onclick="sendQuickMessage('latest news')">
                Latest News
            </button>

            <button class="quick-btn"
                onclick="sendQuickMessage('fmcg news')">
                FMCG News
            </button>

            <button class="quick-btn"
                onclick="sendQuickMessage('infrastructure news')">
                Infrastructure
            </button>

            <button class="quick-btn"
                onclick="sendQuickMessage('ai news')">
                AI News
            </button>

            <button class="quick-btn"
                onclick="sendQuickMessage('summary of reliance')">
                News Summary
            </button>

            <button class="quick-btn"
                onclick="sendQuickMessage('latest business news')">
                Business News
            </button>

        </div>

    </div>

</div>

	
	        <!-- Footer -->
	        <div class="chat-footer">
	            <input type="text" id="chat-input" placeholder="Type here..." autocomplete="off">
	            <button id="send-msg-btn" onclick="processUserChat()">
	                <i class="fa fa-paper-plane"></i>
	            </button>
	        </div>
	    </div>
	</div>
	
	<script>
		function toggleChatWindow() {
		    var win = document.getElementById('chat-window');
		    if (win.style.display === 'none' || win.style.display === '') {
		        win.style.display = 'flex';
		        document.getElementById('chat-input').focus();
		    } else {
		        win.style.display = 'none';
		    }
		}
		
		function processUserChat() {
		    var input = document.getElementById('chat-input');
		    var body = document.getElementById('chat-body');
		    var msg = input.value.trim();
		
		    if(msg === "") return;
		
		    // 1. Add User Message
		    body.innerHTML += '<div class="msg-user">' + msg + '</div>';
		    input.value = "";
		    body.scrollTop = body.scrollHeight;
		
		    // 2. AJAX to Servlet
		    var xhr = new XMLHttpRequest();
		    xhr.open("POST", "ChatbotServlet", true);
		    xhr.setRequestHeader("Content-type", "application/x-www-form-urlencoded");
		    xhr.onreadystatechange = function() {
		        if (xhr.readyState == 4 && xhr.status == 200) {
		            // 3. Add Bot Response
		            body.innerHTML += '<div class="msg-bot">' + xhr.responseText + '</div>';
		            body.scrollTop = body.scrollHeight;
		        } else if (xhr.readyState == 4) {
		            // Error handling
		            body.innerHTML += '<div class="msg-bot">Sorry, I am having trouble connecting.</div>';
		            body.scrollTop = body.scrollHeight;
		        }
		    };
		    xhr.send("msg=" + encodeURIComponent(msg));
		}
		
		// Support Enter Key
		document.getElementById('chat-input').addEventListener('keypress', function (e) {
		    if (e.key === 'Enter') { processUserChat(); }
		});
		
		function sendQuickMessage(message) {

		    document.getElementById("chat-input").value = message;

		    processUserChat();
		}
	</script>

    <!-- Footer -->
    <footer class="footer-bottom">
        <div class="container text-center">
            <p class="mb-0 text-muted">&copy; 2025-26 EduMap Aggragator. All Rights Reserved.</p>
            <div class="mt-2">
                <a href="#" class="text-primary me-3 text-decoration-none">Privacy Policy</a>
                <a href="#" class="text-primary text-decoration-none">Terms of Service</a>
            </div>
        </div>
    </footer>

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

</body>
</html>