package com.source;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.database.ConnectionProvider;


@WebServlet("/CustomerRegistration")
public class CustomerRegistration extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private Connection con;

    public CustomerRegistration() {
        super();
        // TODO Auto-generated constructor stub
    }

    public void init(ServletConfig config) throws ServletException {
        try {
            con = ConnectionProvider.getConnection();
            System.out.println("Database Connection Established: " + (con != null));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
	
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        String name = request.getParameter("name");
        String address = request.getParameter("address");
        String mobile = request.getParameter("mobile");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String user_type = request.getParameter("user_type");

        System.out.println("Customer Registration Request:");
        System.out.println("Email: " + email + " | Mobile: " + mobile);

        if (con == null) {
            System.out.println("Database connection is NULL!");
            response.sendRedirect("CustomerRegistration.jsp?error=db");
            return;
        }

        String sql = "INSERT INTO customer_details (name, address, email, mobile, password, user_type) VALUES (?, ?, ?, ?, ?, ?)";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, name);
            ps.setString(2, address);
            ps.setString(3, email);
            ps.setString(4, mobile);
            ps.setString(5, password);
            ps.setString(6, user_type);

            int i = ps.executeUpdate();

            if (i > 0) {
                System.out.println("âœ… Registration successful for: " + email);
                response.sendRedirect("CustomerLogin.jsp?success=1");
            } else {
                System.out.println("â�Œ Registration failed for: " + email);
                response.sendRedirect("CustomerRegistration.jsp?fail=1");
            }

        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("CustomerRegistration.jsp?error=sql");
        }
    }

    public void destroy() {
        try {
            if (con != null) con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
