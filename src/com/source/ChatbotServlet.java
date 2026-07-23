package com.source;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ChatbotServlet")
public class ChatbotServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String rawMsg = request.getParameter("msg");
        if (rawMsg == null || rawMsg.trim().isEmpty()) return;

        String userMsg = rawMsg.toLowerCase();
        
        if(userMsg.contains("positive news") ||
        		   userMsg.contains("bullish news")) {

        		    try {

        		        Class.forName("com.mysql.cj.jdbc.Driver");

        		        Connection conn = DriverManager.getConnection(
        		                "jdbc:mysql://localhost:3306/newsdb",
        		                "root",
        		                "");

        		        String sql = "SELECT id, title FROM news WHERE sentiment_label='Bullish' ORDER BY created_at DESC LIMIT 5";

        		        PreparedStatement pstmt = conn.prepareStatement(sql);
        		        ResultSet rs = pstmt.executeQuery();

        		        StringBuilder res = new StringBuilder();
        		        res.append("<b> Positive News:</b><br><br>");

        		        while(rs.next()) {

        		            res.append("<div style='margin-bottom:10px;'>");
        		            res.append("<a href='ReadNews.jsp?id=");
        		            res.append(rs.getInt("id"));
        		            res.append("' style='color:#0d6efd;text-decoration:none;font-weight:bold;'>");
        		            
        		            res.append(rs.getString("title"));
        		            res.append("</a></div>");
        		        }

        		        response.getWriter().write(res.toString());
        		        conn.close();
        		        return;

        		    } catch(Exception e) {
        		        e.printStackTrace();
        		    }
        		}
        
        if(userMsg.contains("negative news") ||
        		   userMsg.contains("bearish news")) {

        		    try {

        		        Class.forName("com.mysql.cj.jdbc.Driver");

        		        Connection conn = DriverManager.getConnection(
        		                "jdbc:mysql://localhost:3306/newsdb",
        		                "root",
        		                "");

        		        String sql = "SELECT id, title FROM news WHERE sentiment_label='Bearish' ORDER BY created_at DESC LIMIT 5";

        		        PreparedStatement pstmt = conn.prepareStatement(sql);
        		        ResultSet rs = pstmt.executeQuery();

        		        StringBuilder res = new StringBuilder();
        		        res.append("<b>Negative News:</b><br><br>");

        		        while(rs.next()) {

        		            res.append("<div style='margin-bottom:10px;'>");
        		            res.append("<a href='ReadNews.jsp?id=");
        		            res.append(rs.getInt("id"));
        		            res.append("' style='color:#0d6efd;text-decoration:none;font-weight:bold;'>");
        		            
        		            res.append(rs.getString("title"));
        		            res.append("</a></div>");
        		        }

        		        response.getWriter().write(res.toString());
        		        conn.close();
        		        return;

        		    } catch(Exception e) {
        		        e.printStackTrace();
        		    }
        		}
        
        if(userMsg.contains("trending news") ||
        		   userMsg.contains("popular news")) {

        		    try {

        		        Class.forName("com.mysql.cj.jdbc.Driver");

        		        Connection conn = DriverManager.getConnection(
        		                "jdbc:mysql://localhost:3306/newsdb",
        		                "root",
        		                "");

        		        String sql = "SELECT id, title, views FROM news ORDER BY views DESC LIMIT 5";

        		        PreparedStatement pstmt = conn.prepareStatement(sql);
        		        ResultSet rs = pstmt.executeQuery();

        		        StringBuilder trendingNews = new StringBuilder();
        		        trendingNews.append("<b> Trending News:</b><br><br>");

        		        while(rs.next()) {

        		            trendingNews.append("<div style='margin-bottom:10px;'>");
        		            trendingNews.append("<a href='ReadNews.jsp?id=");
        		            trendingNews.append(rs.getInt("id"));
        		            trendingNews.append("' style='color:#0d6efd;text-decoration:none;font-weight:bold;'>");
        		            
        		            trendingNews.append(rs.getString("title"));
        		            trendingNews.append("</a>");
        		            trendingNews.append(" (Views: ");
        		            trendingNews.append(rs.getInt("views"));
        		            trendingNews.append(")</div>");
        		        }

        		        response.setContentType("text/html");
        		        response.setCharacterEncoding("UTF-8");
        		        response.getWriter().write(trendingNews.toString());

        		        conn.close();
        		        return;

        		    } catch(Exception e) {
        		        e.printStackTrace();
        		        response.getWriter().write("Error fetching trending news.");
        		        return;
        		    }
        		}
        
        if(userMsg.equals("help") ||userMsg.contains("what can you do")) {

            response.setContentType("text/html");
            response.setCharacterEncoding("UTF-8");

            response.getWriter().write(
                "<b>I can help you with:</b><br><br>" +
                "• Latest News<br>" +
                "• Today's News<br>" +
                "• News Summary<br>" +
                "• FMCG News<br>" +
                "• Infrastructure News<br>" +
                "• AI News<br>" +
                "• Business News Search<br>" +
                "• Sentiment Analysis<br><br>" +

                "<b>Examples:</b><br>" +
                "latest news<br>" +
                "summary of reliance<br>" +
                "fmcg news<br>" +
                "infrastructure news<br>" +
                "sentiment of reliance news"
            );

            return;
        }

        if(userMsg.contains("latest news") ||
           userMsg.contains("today news") ||
           userMsg.contains("today's news") ||
           userMsg.contains("todays news")) {

            try {

                Class.forName("com.mysql.cj.jdbc.Driver");

                Connection conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/newsdb",
                        "root",
                        "");

                String sql = "SELECT id, title FROM news ORDER BY created_at DESC LIMIT 5";

                PreparedStatement pstmt = conn.prepareStatement(sql);
                ResultSet rs = pstmt.executeQuery();

                StringBuilder latestNews = new StringBuilder();
                latestNews.append("<b>Latest News:</b><br><br>");

                while(rs.next()) {

                    latestNews.append("<div style='margin-bottom:10px;'>");
                    latestNews.append("<a href='ReadNews.jsp?id=");
                    latestNews.append(rs.getInt("id"));
                    latestNews.append("' style='color:#0d6efd;text-decoration:none;font-weight:bold;'>");
                    latestNews.append("• ");
                    latestNews.append(rs.getString("title"));
                    latestNews.append("</a></div>");
                }

                response.setContentType("text/html");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write(latestNews.toString());

                conn.close();
                return;

            } catch(Exception e) {
                e.printStackTrace();
                response.getWriter().write("Error fetching latest news.");
                return;
            }
        }
        
        
        String msg = rawMsg.toLowerCase();

        if(msg.contains("summary") || msg.contains("summarize")) {

            String searchTerm = msg
                    .replace("summary", "")
                    .replace("summarize", "")
                    .replace("of", "")
                    .replace("about", "")
                    .replace("news", "")
                    .trim();

            if(searchTerm.isEmpty()) {
                response.setContentType("text/html");
                response.getWriter().write("Please enter a news topic. Example: summary of Reliance");
                return;
            }

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");

                Connection conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/newsdb",
                        "root",
                        "");

                String sql = "SELECT title, short_desc FROM news WHERE LOWER(title) LIKE ? LIMIT 1";

                PreparedStatement pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, "%" + searchTerm + "%");

                ResultSet rs = pstmt.executeQuery();

                if(rs.next()) {

                    String title = rs.getString("title");
                    String summary = rs.getString("short_desc");

                    response.setContentType("text/html");
                    response.setCharacterEncoding("UTF-8");

                    response.getWriter().write(
                        "<b>" + title + "</b><br><br>" + summary
                    );

                } else {

                    response.setContentType("text/html");
                    response.getWriter().write(
                        "No news found for: " + searchTerm
                    );
                }

                conn.close();
                return;

            } catch(Exception e) {
                e.printStackTrace();
                response.getWriter().write("Error fetching summary.");
                return;
            }
        }
        
        String chatbotReply = ChatbotEngine.getResponse(rawMsg);

        if (!chatbotReply.equals("Please ask me something related to business news.")) {
            response.setContentType("text/html");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write(chatbotReply);
            return;
        }
        
        // 1. CLEAN THE MESSAGE
        // Remove filler words and split by spaces to get individual keywords
        String cleanMsg = rawMsg.toLowerCase()
                     .replaceAll("\\b(give|me|some|updates|on|news|article|find|about|show|the|please|tell|latest)\\b", " ")
                     .trim();
        
        // Split into words (e.g., "CASE Construction" becomes ["case", "construction"])
        String[] words = cleanMsg.split("\\s+");

        StringBuilder res = new StringBuilder();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/newsdb", "root", "");
            
            // 2. DYNAMIC SQL BUILDING
            // We want to find articles where EVERY word appears somewhere in Title, Content, or Keywords
            StringBuilder sql = new StringBuilder("SELECT id, title FROM news WHERE ");
            for (int i = 0; i < words.length; i++) {
                if (i > 0) sql.append(" AND "); // Use AND so it must contain all keywords
                sql.append("(LOWER(title) LIKE ? OR LOWER(content) LIKE ? OR LOWER(keywords) LIKE ?)");
            }
            sql.append(" LIMIT 5");

            PreparedStatement pstmt = conn.prepareStatement(sql.toString());
            
            // 3. FILL THE PARAMETERS
            int paramIndex = 1;
            for (String word : words) {
                String pattern = "%" + word + "%";
                pstmt.setString(paramIndex++, pattern); // For Title
                pstmt.setString(paramIndex++, pattern); // For Content
                pstmt.setString(paramIndex++, pattern); // For Keywords
            }

            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                res.append("I found these news articles for you:<br><br>");
                do {
                    res.append("<div style='margin-bottom:10px;'>");
                    res.append("<a href='ReadNews.jsp?id=" + rs.getInt("id") + "' style='color:#0d6efd; text-decoration:none; font-weight:bold;'>");
                    res.append("• " + rs.getString("title"));
                    res.append("</a></div>");
                } while (rs.next());
            } else {
                res.append("I couldn't find news matching those words. <br>Try a simpler name like 'CASE' or 'Equipment'.");
            }
            
            conn.close();
        } catch (Exception e) {
            res.append("<b>Error:</b> Database connection failed.");
            e.printStackTrace();
        }

        response.setContentType("text/html");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(res.toString());
    }
}