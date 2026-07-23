<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<%
    String pageName = request.getParameter("page");
    if (pageName == null) pageName = "add_news";

    String dbUrl = "jdbc:mysql://localhost:3306/newsdb";
    String dbUser = "root";
    String dbPass = "";
    Connection conn = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(dbUrl, dbUser, dbPass);
    } catch (Exception e) {
        out.println("Connection Error: " + e.getMessage());
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | News Management</title>
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root {
            --primary: #4e73df;
            --secondary: #858796;
            --success: #1cc88a;
            --dark: #1a202c;
            --sidebar-width: 260px;
            --body-bg: #f8f9fc;
        }

        body { 
            font-family: 'Inter', sans-serif; 
            background-color: var(--body-bg); 
            overflow-x: hidden;
        }

        /* Sidebar Styling */
        .sidebar { 
            width: var(--sidebar-width); 
            background: linear-gradient(180deg, var(--dark) 0%, #2d3748 100%); 
            color: #fff; 
            height: 100vh; 
            position: fixed; 
            transition: all 0.3s;
            z-index: 1000;
        }
        
        .sidebar-brand {
            padding: 1.5rem;
            font-size: 1.25rem;
            font-weight: 700;
            color: #fff;
            border-bottom: 1px solid rgba(255,255,255,0.1);
            margin-bottom: 1rem;
        }

        .sidebar a { 
            color: rgba(255,255,255,0.7); 
            text-decoration: none; 
            display: flex;
            align-items: center;
            padding: 0.8rem 1.5rem; 
            margin: 0.2rem 1rem;
            border-radius: 8px;
            font-weight: 500;
            transition: 0.2s;
        }

        .sidebar a i { width: 25px; font-size: 1.1rem; }
        
        .sidebar a:hover { 
            background: rgba(255,255,255,0.1); 
            color: #fff; 
        }

        .sidebar a.active { 
            background: var(--primary); 
            color: #white; 
            box-shadow: 0 4px 12px rgba(78, 115, 223, 0.3);
        }

        /* Main Content Wrapper */
        .main-wrapper { 
            margin-left: var(--sidebar-width); 
            width: calc(100% - var(--sidebar-width));
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* Top Header */
        .top-header {
            background: #fff;
            padding: 0.75rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
            margin-bottom: 1.5rem;
        }

        .content-area { padding: 0 2rem 2rem 2rem; flex: 1; }

        /* Modern Card Styling */
        .card { 
            border: none; 
            border-radius: 12px;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 120, 0.1); 
            background: #fff;
        }

        .card-header {
            background: #fff;
            border-bottom: 1px solid #edf2f7;
            padding: 1.25rem;
            font-weight: 700;
            color: var(--primary);
        }

        /* Upload Zone */
        .upload-zone { 
            border: 2px dashed #cbd5e0; 
            background-color: #fbfbfb; 
            padding: 40px; 
            border-radius: 12px; 
            text-align: center;
            cursor: pointer !important;
            transition: 0.3s;
        }
        .upload-zone:hover { border-color: #4e73df !important; background-color: #f8faff !important; }

        /* Badge Styling */
        .badge-cat {
		    display: inline-block;
		    padding: 3px 10px;
		    border-radius: 4px;
		    font-weight: 700;
		    font-size: 11px;
		    text-transform: uppercase;
		    background-color: #ffffff;
		    color: black;             /* Dark Gray text */
		    border: 2.5px solid #dee2e6;/* Visible Gray Border */
		}

        /* Footer */
        footer {
            background: #fff;
            padding: 1.5rem;
            text-align: center;
            border-top: 1px solid #edf2f7;
            color: var(--secondary);
            font-size: 0.9rem;
        }

        /* Responsive */
        @media (max-width: 992px) {
            .sidebar { transform: translateX(-100%); }
            .main-wrapper { margin-left: 0; width: 100%; }
            .sidebar.show { transform: translateX(0); }
        }
    </style>
</head>
<body>

<!-- Sidebar -->
<aside class="sidebar">
    <div class="sidebar-brand">
        <i class="fas fa-bolt me-2"></i>EduMap Admin
    </div>
    <div class="sidebar-nav">
    	<a href="adminHome.jsp"><i class="fas fa-home"></i> Home Page</a>
        <a href="?page=add_news" class="<%= pageName.equals("add_news") ? "active":"" %>"><i class="fas fa-plus-circle"></i> Add News</a>
        <a href="?page=view_news" class="<%= pageName.equals("view_news") ? "active":"" %>"><i class="fas fa-newspaper"></i> View All News</a>
        <%-- <a href="?page=add_market" class="<%= pageName.equals("add_market") ? "active":"" %>"><i class="fas fa-chart-line"></i> Market Insights</a> --%>
        <a href="?page=feedbacks" class="<%= pageName.equals("feedbacks") ? "active":"" %>"><i class="fas fa-comments"></i> User Feedback</a>
        <%-- <a href="?page=contacts" class="<%= pageName.equals("contacts") ? "active":"" %>"><i class="fas fa-envelope"></i> Inquiries</a> --%>
        <hr style="opacity: 0.1; margin: 1rem 1.5rem;">
        <a href="index.jsp?logout" class="text-danger"><i class="fas fa-sign-out-alt"></i> Logout</a>
    </div>
</aside>

<!-- Main Wrapper -->
<div class="main-wrapper">
    
    <!-- Top Header -->
    <header class="top-header">
        <h5 class="m-0 fw-bold text-dark"><%= pageName.replace("_", " ").toUpperCase() %></h5>
        <div class="d-flex align-items-center">
            <a href="index.jsp" target="_blank" class="btn btn-sm btn-outline-primary rounded-pill px-3">
                <i class="fas fa-external-link-alt me-2"></i>View Website
            </a>
            <div class="ms-3 border-start ps-3 d-none d-md-block">
                <span class="small text-muted">Admin User</span>
            </div>
        </div>
    </header>

    <!-- Body Content Area -->
    <main class="content-area">

        <!-- PAGE: ADD NEWS -->
        <% if(pageName.equals("add_news")) { %>
        <div class="card">
            <div class="card-header"><i class="fas fa-edit me-2"></i>Create New Post</div>
            <div class="card-body p-4">
                <form action="NewsServlet" method="POST" enctype="multipart/form-data">
                    <input type="hidden" name="action" value="add">
                    <div class="row">
                        <div class="col-md-8 mb-3">
                            <label class="form-label fw-bold">News Title</label>
                            <input type="text" name="title" class="form-control" placeholder="Enter headline..." required>
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label fw-bold">Category</label>
                            <select name="category" class="form-select">
                                <option>Electrification</option>
                                <option>Market Statistics</option>
                                <option>Autonomous Driving (ADAS)</option>
                                <option>Future Mobility</option>
                                <option>Automotive AI</option>
                                
                                <option>Stock Market</option>
								<option>Sensex & Nifty</option>
								<option>RBI Policy</option>
								<option>Budget 2026</option>
								<option>Startup Funding</option>
								<option>Crude Oil Prices</option>
								<option>Cryptocurrency</option>
								<option>Indian Economy</option>
								<option>Corporate Earnings</option>
								<option>Mergers & Acquisitions</option>
								<option>Foreign Exchange (Forex)</option>
								<option>Electric Vehicles (EV)</option>
								<option>Banking & Finance</option>
								<option>Real Estate Market</option>
								<option>Global Trade Wars</option>
								<option>Inflation & Interest Rates</option>
								<option>IPO News</option>
								<option>AI & Tech Industry</option>
								<option>FMCG Sector</option>
								<option>Infrastructure & Government Policy</option>
                            </select>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Short Description</label>
                        <textarea name="short_desc" class="form-control" rows="2" placeholder="Brief summary of the news..."></textarea>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Full Content</label>
                        <textarea name="content" class="form-control" rows="8" placeholder="Write full article here..."></textarea>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-bold">Image Gallery</label>
                        <div id="upload-zone" class="upload-zone">
                            <i class="fas fa-cloud-upload-alt fa-3x text-primary mb-2"></i>
                            <h6 class="fw-bold">Drag and drop images here</h6>
                            <p class="text-muted small">or click to browse from your computer</p>
                            <div id="image-preview-container" class="d-flex flex-wrap justify-content-center mt-3"></div>
                        </div>
                        <input type="file" name="image" id="hidden-file-input" multiple style="display: none;">
                    </div>
                    
                   

                    <button type="submit" class="btn btn-primary px-5 py-2 fw-bold rounded-pill d-block mx-auto mt-4">
					    <i class="fas fa-paper-plane me-2"></i>Publish News
					</button>
                </form>
            </div>
        </div>
        <% } %>

        <!-- PAGE: VIEW NEWS -->
        <% if(pageName.equals("view_news")) { %>
        <div class="card">
            <div class="card-header"><i class="fas fa-list me-2"></i>Article Management</div>
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="bg-light">
                            <tr>
                                <th class="ps-4">ID</th>
                                <th>Thumbnail</th>
                                <th>Headline</th>
                                <th>Category</th>
                                <th class="text-center">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% 
                            try {
                                Statement st = conn.createStatement();
                                ResultSet rs = st.executeQuery("SELECT * FROM news ORDER BY id DESC");
                                while(rs.next()) {
                            %>
                            <tr>
                                <td class="ps-4 text-muted">#<%= rs.getInt("id") %></td>
                                <td>
                                    <img src="uploads/<%= rs.getString("image") %>" class="rounded" width="60" height="40" style="object-fit:cover;">
                                </td>
                                <td class="fw-bold text-dark"><%= rs.getString("title").substring(0, Math.min(rs.getString("title").length(), 40)) %>...</td>
                                <td><span class="badge-cat"><%= rs.getString("category") %></span></td>
                                <td class="text-center">
                                    <!-- <button class="btn btn-sm btn-light text-primary me-1"><i class="fas fa-edit"></i></button> -->
                                    <button class="btn btn-sm btn-light text-primary me-1" 
									        data-bs-toggle="modal" 
									        data-bs-target="#editNewsModal"
									        data-id="<%= rs.getInt("id") %>"
									        data-title="<%= rs.getString("title").replace("\"", "&quot;") %>"
									        data-category="<%= rs.getString("category") %>"
									        <%-- Crucial Fix: Replacing double quotes with HTML entities --%>
									        data-short="<%= rs.getString("short_desc") != null ? rs.getString("short_desc").replace("\"", "&quot;") : "" %>"
									        data-content="<%= rs.getString("content").replace("\"", "&quot;") %>">
									       
									    <i class="fas fa-edit"></i>
									</button>
                                    <a href="NewsServlet?action=delete&id=<%= rs.getInt("id") %>" class="btn btn-sm btn-light text-danger" onclick="return confirm('Confirm deletion?');"><i class="fas fa-trash"></i></a>
                                </td>
                            </tr>
                            <% } } catch(Exception e) {} %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
        <% } %>
          
        <!-- PAGE: FEEDBACKS / USER REVIEWS -->
		<% if(pageName.equals("feedbacks")) { %>
		<div class="card">
		    <div class="card-header d-flex justify-content-between align-items-center">
		        <span><i class="fas fa-comments me-2"></i>User Feedbacks & Reviews</span>
		    </div>
		    <div class="card-body p-0">
		        <div class="table-responsive">
		            <table class="table table-hover align-middle mb-0">
		                <thead class="bg-light">
		                    <tr>
		                        <th class="ps-4">User</th>
		                        <th>Article</th>
		                        <th>Message</th>
		                        <th>Date</th>
		                        <th class="text-center">Action</th>
		                    </tr>
		                </thead>
		                <tbody>
		                    <% 
		                    try {
		                        // Joining feedback with news table to show the article title
		                        String query = "SELECT feedback.*, news.title as news_title FROM feedback " +
		                                       "JOIN news ON feedback.news_id = news.id ORDER BY feedback.id DESC";
		                        Statement st = conn.createStatement();
		                        ResultSet rsFb = st.executeQuery(query);
		                        boolean hasFeedback = false;
		                        
		                        while(rsFb.next()) {
		                            hasFeedback = true;
		                    %>
		                    <tr>
		                        <td class="ps-4">
		                            <div class="d-flex align-items-center">
		                                <div class="rounded-circle bg-primary text-white d-flex align-items-center justify-content-center me-2" style="width:35px; height:35px; font-weight:bold; font-size:12px;">
		                                    <%= rsFb.getString("user_name").substring(0,1).toUpperCase() %>
		                                </div>
		                                <span class="fw-bold"><%= rsFb.getString("user_name") %></span>
		                            </div>
		                        </td>
		                        <td>
		                            <small class="text-primary fw-600">
		                                <%= rsFb.getString("news_title").length() > 30 ? rsFb.getString("news_title").substring(0,30)+"..." : rsFb.getString("news_title") %>
		                            </small>
		                        </td>
		                        <td>
		                            <p class="mb-0 small text-muted" style="max-width: 300px; white-space: normal;">
		                                "<%= rsFb.getString("message") %>"
		                            </p>
		                        </td>
		                        <td>
		                            <small class="text-muted">
		                                <%= new java.text.SimpleDateFormat("dd MMM, yyyy").format(rsFb.getTimestamp("created_at")) %>
		                            </small>
		                        </td>
		                        <td class="text-center">
		                            <a href="NewsServlet?action=delete_feedback&id=<%= rsFb.getInt("id") %>" 
		                               class="btn btn-sm btn-light text-danger" 
		                               onclick="return confirm('Delete this feedback permanently?');">
		                                <i class="fas fa-trash"></i>
		                            </a>
		                        </td>
		                    </tr>
		                    <% 
		                        } 
		                        if(!hasFeedback) {
		                            out.println("<tr><td colspan='5' class='text-center py-5 text-muted'>No feedbacks found.</td></tr>");
		                        }
		                    } catch(Exception e) { 
		                        out.println("Error: " + e.getMessage()); 
		                    } 
		                    %>
		                </tbody>
		            </table>
		        </div>
		    </div>
		</div>
		<% } %>
		
		<!-- EDIT NEWS MODAL -->
		<div class="modal fade" id="editNewsModal" tabindex="-1" aria-hidden="true">
		    <div class="modal-dialog modal-lg modal-dialog-centered">
		        <div class="modal-content border-0 shadow-lg">
		            <div class="modal-header bg-primary text-white">
		                <h5 class="modal-title fw-bold"><i class="fas fa-edit me-2"></i>Edit Article</h5>
		                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
		            </div>
		            <form action="EditNewsServlet" method="POST" enctype="multipart/form-data">
		                <div class="modal-body p-4">
		                    <input type="hidden" name="action" value="update">
		                    <input type="hidden" name="id" id="edit_id">
		                    
		                    <div class="row mb-3">
		                        <div class="col-md-8">
		                            <label class="form-label fw-bold">Headline</label>
		                            <input type="text" name="title" id="edit_title" class="form-control" required>
		                        </div>
		                        <div class="col-md-4">
		                            <label class="form-label fw-bold">Category</label>
		                            <select name="category" id="edit_category" class="form-select">
		                                <option>Electrification</option>
		                                <option>Market Statistics</option>
		                                <option>Autonomous Driving (ADAS)</option>
		                                <option>Future Mobility</option>
		                                <option>Automotive AI</option>
		                                
		                                <option>Stock Market</option>
										<option>Sensex & Nifty</option>
										<option>RBI Policy</option>
										<option>Budget 2026</option>
										<option>Startup Funding</option>
										<option>Crude Oil Prices</option>
										<option>Cryptocurrency</option>
										<option>Indian Economy</option>
										<option>Corporate Earnings</option>
										<option>Mergers & Acquisitions</option>
										<option>Foreign Exchange (Forex)</option>
										<option>Electric Vehicles (EV)</option>
										<option>Banking & Finance</option>
										<option>Real Estate Market</option>
										<option>Global Trade Wars</option>
										<option>Inflation & Interest Rates</option>
										<option>IPO News</option>
										<option>AI & Tech Industry</option>
										<option>FMCG Sector</option>
										<option>Infrastructure & Government Policy</option>
		                            </select>
		                        </div>
		                    </div>
		
		                    <div class="mb-3">
							    <label class="form-label fw-bold">Short Description</label>
							    <textarea name="short_desc" id="edit_short" class="form-control" rows="2"></textarea>
							</div>
		
		                    <div class="mb-3">
		                        <label class="form-label fw-bold">Full Content</label>
		                        <textarea name="content" id="edit_content" class="form-control" rows="6"></textarea>
		                    </div>
		                    
		                    <div class="mb-0">
		                        <label class="form-label fw-bold">Update Thumbnail (Optional)</label>
		                        <input type="file" name="image" class="form-control">
		                        <small class="text-muted">Leave empty to keep existing image.</small>
		                    </div>
		                </div>
		               <!-- <div style="text-align:center; margin-bottom:15px;"> -->

   <
       
		                <div class="modal-footer bg-light">
		                    <button type="button" class="btn btn-secondary rounded-pill px-4" data-bs-dismiss="modal">Cancel</button>
		                    <button type="submit" class="btn btn-primary rounded-pill px-4 fw-bold">Save Changes</button>
		                </div>
		            </form>
		        </div>
		    </div>
		</div>

    </main>

    <!-- Footer -->
    <footer>
        <div class="container">
            &copy; 2025-26 Business News Aggregator. All Rights Reserved. 
            <span class="mx-2">|</span> 
            <a href="#">Privacy Policy</a>
        </div>
    </footer>
</div>

<script>
document.addEventListener("DOMContentLoaded", function() {
    const uploadZone = document.getElementById('upload-zone');
    const hiddenFileInput = document.getElementById('hidden-file-input');
    const previewContainer = document.getElementById('image-preview-container');

    // 1. Click to trigger file input
    uploadZone.addEventListener('click', () => hiddenFileInput.click());

    // 2. Handle file selection & Previews
    hiddenFileInput.addEventListener('change', function() {
        handleFiles(this.files);
    });

    // 3. Drag & Drop Logic
    uploadZone.addEventListener('dragover', (e) => {
        e.preventDefault();
        uploadZone.style.borderColor = "#4e73df";
        uploadZone.style.background = "#f0f4ff";
    });

    uploadZone.addEventListener('dragleave', () => {
        uploadZone.style.borderColor = "#cbd5e0";
        uploadZone.style.background = "#fbfbfb";
    });

    uploadZone.addEventListener('drop', (e) => {
        e.preventDefault();
        uploadZone.style.borderColor = "#cbd5e0";
        uploadZone.style.background = "#fbfbfb";
        
        const files = e.dataTransfer.files;
        hiddenFileInput.files = files; // Assign dropped files to input
        handleFiles(files);
    });

    function handleFiles(files) {
        previewContainer.innerHTML = ""; // Clear old previews
        
        Array.from(files).forEach(file => {
            if (file.type.startsWith('image/')) {
                const reader = new FileReader();
                reader.onload = (e) => {
                    const imgWrapper = document.createElement('div');
                    imgWrapper.style.cssText = "position:relative; margin:5px;";
                    
                    const img = document.createElement('img');
                    img.src = e.target.result;
                    img.style.cssText = "width:80px; height:60px; object-fit:cover; border-radius:5px; border:1px solid #ddd;";
                    
                    imgWrapper.appendChild(img);
                    previewContainer.appendChild(imgWrapper);
                };
                reader.readAsDataURL(file);
            }
        });
    }
});
</script>

<script>
    // Script to populate the modal with data from the clicked button
    const editModal = document.getElementById('editNewsModal');
    editModal.addEventListener('show.bs.modal', function (event) {
        const button = event.relatedTarget;
        
        const id = button.getAttribute('data-id');
        const title = button.getAttribute('data-title');
        const category = button.getAttribute('data-category');
        const short = button.getAttribute('data-short'); // Check this matches the button
        const content = button.getAttribute('data-content');
        
        
        // Make sure 'edit_short' matches the ID of your textarea
        editModal.querySelector('#edit_id').value = id;
        editModal.querySelector('#edit_title').value = title;
        editModal.querySelector('#edit_category').value = category;
        editModal.querySelector('#edit_short').value = short; // This fills the textarea
        editModal.querySelector('#edit_content').value = content;
        
    });
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<!-- (Keep your existing JS logic for file uploads) -->
</body>
</html>