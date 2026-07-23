package com.source;

import java.io.*;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/EditNewsServlet")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, 
                 maxFileSize = 1024 * 1024 * 10, 
                 maxRequestSize = 1024 * 1024 * 50)
public class EditNewsServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private String dbUrl = "jdbc:mysql://localhost:3306/newsdb";
    private String dbUser = "root";
    private String dbPass = "";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        // 1. Collect Form Data
        int id = Integer.parseInt(request.getParameter("id"));
        String title = request.getParameter("title");
        String category = request.getParameter("category");
        String shortDesc = request.getParameter("short_desc");
        String content = request.getParameter("content");
        

        // 2. AI Processing (Update Sentiment & Keywords based on new content)
        // This ensures the Bullish/Bearish status updates if you change the text
        int score = SentimentAnalyzer.calculateSentiment(content);
        String label = (score > 2) ? "Bullish" : (score < 2) ? "Bearish" : "Neutral";
        String keywords = SentimentAnalyzer.extractKeywords(title + " " + shortDesc);
        if(keywords == null || keywords.isEmpty()) keywords = category;

        // 3. Handle Optional Image Upload
        String fileName = "";
        Part filePart = request.getPart("image");
        fileName = extractFileName(filePart);

        Connection conn = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(dbUrl, dbUser, dbPass);

            String sql;
            PreparedStatement pstmt;

            if (fileName != null && !fileName.isEmpty()) {
                // SCENARIO A: User uploaded a NEW image
                String appPath = request.getServletContext().getRealPath("");
                String savePath = appPath + File.separator + "uploads";
                String uniqueName = System.currentTimeMillis() + "_" + fileName;
                filePart.write(savePath + File.separator + uniqueName);

                sql = "UPDATE news SET title=?, category=?, short_desc=?, content=?, sentiment_score=?, sentiment_label=?, keywords=?, image=? WHERE id=?";
                pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, title);
                pstmt.setString(2, category);
                pstmt.setString(3, shortDesc);
                pstmt.setString(4, content);
                pstmt.setInt(5, score);
                pstmt.setString(6, label);
                pstmt.setString(7, keywords);
                pstmt.setString(8, uniqueName); // Update with new image
               
                pstmt.setInt(9, id);
            } else {
                // SCENARIO B: No new image, keep the existing one
                sql = "UPDATE news SET title=?, category=?, short_desc=?, content=?, sentiment_score=?, sentiment_label=?, keywords=? WHERE id=?";
                pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, title);
                pstmt.setString(2, category);
                pstmt.setString(3, shortDesc);
                pstmt.setString(4, content);
                pstmt.setInt(5, score);
                pstmt.setString(6, label);
                pstmt.setString(7, keywords);
                pstmt.setInt(8, id);
            }

            pstmt.executeUpdate();
            conn.close();
            
            // Redirect back to the View News table
            response.sendRedirect("AdminDashboard.jsp?page=view_news&status=updated");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("Update Error: " + e.getMessage());
        }
    }

    private String extractFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        if (contentDisp == null) return null;
        for (String s : contentDisp.split(";")) {
            if (s.trim().startsWith("filename")) {
                return s.substring(s.indexOf("=") + 2, s.length() - 1);
            }
        }
        return null;
    }
}