package com;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

/**
 * Servlet implementation class aboutus
 */
@WebServlet("/aboutus")
public class aboutus extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public aboutus() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		   String name = request.getParameter("name");
	        String email = request.getParameter("email");
	        String phone = request.getParameter("phone");
	        String message = request.getParameter("message");

	        try (Connection con = myconnection.getConnection()) {
	            String sql = "INSERT INTO contact_messages (name, email, phone, message) VALUES (?, ?, ?, ?)";
	            PreparedStatement ps = con.prepareStatement(sql);
	            ps.setString(1, name);
	            ps.setString(2, email);
	            ps.setString(3, phone);
	            ps.setString(4, message);

	            int rows = ps.executeUpdate();

	            if (rows > 0) {
	                response.getWriter().println("<h3>✅ Thank you! Your message has been sent.</h3>");
	            } else {
	                response.getWriter().println("<h3>❌ Failed to send message. Try again!</h3>");
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	            response.getWriter().println("<h3>Error: " + e.getMessage() + "</h3>");
	        }
	    }
}
