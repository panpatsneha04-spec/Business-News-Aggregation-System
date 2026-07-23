package com.source;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/FeedbackServlet")
public class FeedbackServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String newsId = request.getParameter("news_id");
        String name = request.getParameter("reviewer_name");
        String message = request.getParameter("review_message");

        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/newsdb", "root", "");
            
            String sql = "INSERT INTO feedback (news_id, user_name, message, created_at) VALUES (?, ?, ?, NOW())";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, Integer.parseInt(newsId));
            pstmt.setString(2, name);
            pstmt.setString(3, message);
            
            pstmt.executeUpdate();
            conn.close();
            
            // Redirect back with a success message
            response.sendRedirect("NewsWorldWide.jsp?msg=ReviewSubmitted");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("NewsWorldWide.jsp?msg=Error");
        }
    }
}