package com.source;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession; 

@WebServlet({"/AdminLogin", "/logout"}) 
public class AdminLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
 public AdminLogin() {
     super();
 }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String path = request.getServletPath(); 

     if ("/logout".equals(path)) {
         HttpSession session = request.getSession(false); 
         if (session != null) {
             session.invalidate(); 
         }
         response.sendRedirect("login.jsp?logout=success");
     } else {
         response.sendRedirect("index.jsp");
     }
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		String username = request.getParameter("username");
		String password = request.getParameter("password");
		
		// Set content type for proper response handling
		response.setContentType("text/html");

		if ("admin".equals(username) && "admin".equals(password)) {
			// 1. Get/Create Session
			HttpSession session = request.getSession();
			
			session.setAttribute("username", username);
			session.setAttribute("userRole", "admin"); 
			//session.setAttribute("userId", rs.getInt("id"));
         session.setMaxInactiveInterval(30 * 60); 
         response.sendRedirect("adminHome.jsp?login=done"); 
		} else {
			request.setAttribute("errorMessage", "Invalid Username or Password. Please try again.");
			
			RequestDispatcher rd = request.getRequestDispatcher("AdminLogin.jsp");
			rd.forward(request, response);
		}
	}
}