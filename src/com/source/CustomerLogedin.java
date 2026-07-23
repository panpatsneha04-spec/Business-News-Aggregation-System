package com.source;

import java.io.IOException; 
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.database.ConnectionProvider;

@WebServlet("/CustomerLogedin")
public class CustomerLogedin extends HttpServlet {
	private static final long serialVersionUID = 1L;
	static Connection con;
	public void init(ServletConfig config) throws ServletException 
	{
		try 
		{
			con=ConnectionProvider.getConnection();
		} 
		catch (Exception e) 
		{
			System.out.println("Exception "+e);
		}
	}
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		String email = request.getParameter("email");
		try {
			PreparedStatement ps = con.prepareStatement("update customer_details set status='Active' where email=?");
			ps.setString(1, email);
			ps.executeUpdate();
			response.sendRedirect("Customers.jsp?activate");
		} catch (Exception e) {
		e.printStackTrace();
	}
}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
	
		String email= request.getParameter("email");
		String password = request.getParameter("password");
		HttpSession session = request.getSession();
		
		//System.out.println("email "+email);
		//System.out.println("Password "+password);

		
		try 
		{
			
			PreparedStatement ps1 = con.prepareStatement("SELECT * FROM `customer_details` where email='"+ email + "' AND password='" + password + "' AND status='Active'");
			ResultSet rs = ps1.executeQuery();
			if (rs.next()) 
			{
				session.setAttribute("userId", rs.getInt("id"));
				session.setAttribute("email", email);
				session.setAttribute("name", rs.getString("name"));
				session.setAttribute("address", rs.getString("address"));
				
				System.out.println("Login Done");
				response.sendRedirect("CustomerHome.jsp?login=done");

			}
			else 
			{
				System.out.println("Login fail");
				response.sendRedirect("CustomerLogin.jsp?fail");
			}
		}
		catch (Exception e) 
		{
			//System.out.println("Exc "+e);
		}
	}
}