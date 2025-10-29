package com;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

/**
 * Servlet implementation class Dashboard
 */
@WebServlet("/Dashboard")
public class Dashboard extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Dashboard() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		  
		        response.setContentType("text/html;charset=UTF-8");

		        try (PrintWriter out = response.getWriter()) {
		            try (Connection con = myconnection.getConnection();
		                 Statement st = con.createStatement();
		                 ResultSet rs = st.executeQuery("SELECT * FROM bookings")) {

		                out.println("<!DOCTYPE html>");
		                out.println("<html lang='en'>");
		                out.println("<head>");
		                out.println("<meta charset='UTF-8'>");
		                out.println("<meta name='viewport' content='width=device-width, initial-scale=1.0'>");
		                out.println("<title>Dashboard</title>");
		                out.println("<link href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css' rel='stylesheet'>");
		                out.println("</head>");
		                out.println("<body class='container py-4'>");

		                out.println("<h1 class='mb-4'>📊 Booking Dashboard</h1>");

		                out.println("<table class='table table-bordered table-striped'>");
		                out.println("<thead><tr>");
		                out.println("<th>ID</th><th>Event</th><th>Name</th><th>Phone</th><th>Email</th><th>Start Date</th><th>End Date</th><th>Members</th><th>Amount</th>");
		                out.println("</tr></thead>");
		                out.println("<tbody>");

		                while (rs.next()) {
		                    out.println("<tr>");
		                    out.println("<td>" + rs.getInt("id") + "</td>");
		                    out.println("<td>" + rs.getString("eventName") + "</td>");
		                    out.println("<td>" + rs.getString("name") + "</td>");
		                    out.println("<td>" + rs.getString("phone") + "</td>");
		                    out.println("<td>" + rs.getString("email") + "</td>");
		                    out.println("<td>" + rs.getDate("booking_date") + "</td>");
		                    out.println("<td>" + rs.getDate("ending_date") + "</td>");
		                    out.println("<td>" + rs.getInt("members") + "</td>");
		                    out.println("<td>" + rs.getString("amount") + "</td>");
		                    out.println("</tr>");
		                }

		                out.println("</tbody>");
		                out.println("</table>");

		                out.println("</body></html>");

		            } catch (Exception e) {
		                out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
		            }
		        }
		    }

	

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
