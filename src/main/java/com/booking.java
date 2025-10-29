package com;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

/**
 * Servlet implementation class booking
 */
@WebServlet("/booking")
public class booking extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public booking() {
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

	    String eventName = request.getParameter("eventName");
	    String name = request.getParameter("name");
	    String phone = request.getParameter("phone");
	    String email = request.getParameter("email");
	    String date = request.getParameter("date");
	    String end = request.getParameter("end");
	    String members = request.getParameter("members");
	    String amount = request.getParameter("amount");

	    // Get userId from session
	    HttpSession session = request.getSession(false);
	    if (session == null || session.getAttribute("userId") == null) {
	        response.sendRedirect("login.jsp");
	        return;
	    }
	    int userId = (int) session.getAttribute("userId");

	    try (Connection con = myconnection.getConnection()) {
	        // Include user_id in insert
	        String sql = "INSERT INTO bookings (user_id, eventName, name, phone, email, booking_date, ending_date, members, amount) "
	                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
	        PreparedStatement ps = con.prepareStatement(sql);
	        ps.setInt(1, userId); // <-- user_id
	        ps.setString(2, eventName);
	        ps.setString(3, name);
	        ps.setString(4, phone);
	        ps.setString(5, email);
	        ps.setString(6, date);
	        ps.setString(7, end);
	        ps.setInt(8, Integer.parseInt(members));
	        ps.setString(9, amount);

	        int rows = ps.executeUpdate();

	        if (rows > 0) {
	            response.getWriter().println("<h3>✅ Booking Confirmed Successfully!</h3>");
	            response.sendRedirect("UserDashboard.jsp");
	        } else {
	            response.getWriter().println("<h3>❌ Booking Failed. Try again.</h3>");
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	        response.getWriter().println("<h3>Error: " + e.getMessage() + "</h3>");
	    }
	}
}