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
 * Servlet implementation class UpdateBooking
 */
@WebServlet("/UpdateBooking")
public class UpdateBooking extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateBooking() {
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
		  try (Connection con = myconnection.getConnection();
		             PreparedStatement ps = con.prepareStatement(
		                "UPDATE bookings SET eventName=?, name=?, phone=?, email=?, booking_date=?, ending_date=?, members=?, amount=? WHERE id=?")) {
		            
		            ps.setString(1, request.getParameter("eventName"));
		            ps.setString(2, request.getParameter("name"));
		            ps.setString(3, request.getParameter("phone"));
		            ps.setString(4, request.getParameter("email"));
		            ps.setDate(5, java.sql.Date.valueOf(request.getParameter("booking_date")));
		            ps.setDate(6, java.sql.Date.valueOf(request.getParameter("ending_date")));
		            ps.setInt(7, Integer.parseInt(request.getParameter("members")));
		            ps.setString(8, request.getParameter("amount"));
		            ps.setInt(9, Integer.parseInt(request.getParameter("id")));

		            ps.executeUpdate();

		            response.sendRedirect("Dashboard.jsp");

		        } catch (Exception e) {
		            response.getWriter().println("Error while updating: " + e.getMessage());
		        }
		    }

}
