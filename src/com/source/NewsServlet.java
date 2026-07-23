package com.source;

import java.io.*;
import java.sql.*;
import java.util.*;
import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/NewsServlet")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, maxFileSize = 1024 * 1024 * 10, maxRequestSize = 1024 * 1024 * 50)
public class NewsServlet extends HttpServlet {
    private String dbUrl = "jdbc:mysql://localhost:3306/newsdb";
    private String dbUser = "root";
    private String dbPass = "";

    @Override
    public void init(ServletConfig config) throws ServletException {
        super.init(config);
        // Start loading the heavy AI brain in a separate thread 
        // This prevents Tomcat from timing out during startup
        new Thread(new Runnable() {
            public void run() {
                System.out.println("AI background task started...");
                SentimentAnalyzer.init();
            }
        }).start();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        
        if ("update".equals(action)) {
            // handleUpdate(request, response); // (Your existing update method)
            return;
        }

        String title = request.getParameter("title");
        String category = request.getParameter("category");
        String shortDesc = request.getParameter("short_desc");
        String content = request.getParameter("content");
        

        // 1. Process Images
        String appPath = request.getServletContext().getRealPath("");
        String savePath = appPath + File.separator + "uploads";
        File fileSaveDir = new File(savePath);
        if (!fileSaveDir.exists()) fileSaveDir.mkdir();

        String mainImage = "";
        List<String> fileNames = new ArrayList<String>();
        for (Part part : request.getParts()) {
            String fileName = extractFileName(part);
            if (!fileName.isEmpty()) {
                String uniqueName = System.currentTimeMillis() + "_" + fileName;
                part.write(savePath + File.separator + uniqueName);
                fileNames.add(uniqueName);
                if (mainImage.isEmpty()) mainImage = uniqueName;
            }
        }
        String gallery = String.join(",", fileNames);

        // 2. AI CALCULATION (Guaranteed not to crash now)
        int score = SentimentAnalyzer.calculateSentiment(content);
        
        // Logical Mapping: 3=Bullish, 1=Bearish, 2=Neutral
        String label = "Neutral";
        if(score == 3) label = "Bullish";
        else if(score == 1) label = "Bearish";

        // Auto-extract keywords using AI
        String keywords = SentimentAnalyzer.extractKeywords(title + " " + shortDesc);
        if(keywords.isEmpty()) keywords = category;

        // 3. Database Insertion
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(dbUrl, dbUser, dbPass);
            String sql = "INSERT INTO news (title, category, short_desc, content, image, gallery_images, sentiment_score, sentiment_label, keywords, created_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, title);
            pstmt.setString(2, category);
            pstmt.setString(3, shortDesc);
            pstmt.setString(4, content);
            pstmt.setString(5, mainImage);
            pstmt.setString(6, gallery);
            pstmt.setInt(7, score);
            pstmt.setString(8, label);
            pstmt.setString(9, keywords);
        
            
            pstmt.executeUpdate();
            conn.close();
            response.sendRedirect("AdminDashboard.jsp?page=view_news&msg=success");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("DB Error: " + e.getMessage());
        }
    }

    private String extractFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        if (contentDisp == null) return "";
        for (String s : contentDisp.split(";")) {
            if (s.trim().startsWith("filename")) {
                return s.substring(s.indexOf("=") + 2, s.length() - 1);
            }
        }
        return "";
    }
    
    
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("delete".equals(action)) {

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");

                Connection conn = DriverManager.getConnection(
                        dbUrl, dbUser, dbPass);

                int id = Integer.parseInt(request.getParameter("id"));

                PreparedStatement pstmt =
                    conn.prepareStatement(
                        "DELETE FROM news WHERE id=?");

                pstmt.setInt(1, id);
                pstmt.executeUpdate();

                conn.close();

                response.sendRedirect(
                    "AdminDashboard.jsp?page=view_news");

            } catch (Exception e) {
                e.printStackTrace();
            }

            return;
        }

        response.sendRedirect("AdminDashboard.jsp");
    }
}