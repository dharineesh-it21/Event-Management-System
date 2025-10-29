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
 * Servlet implementation class Adminregister
 */
@WebServlet("/Adminregister")
public class Adminregister extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Adminregister() {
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
			String mail = request.getParameter("email");
		    String password = request.getParameter("pass");

		    try (Connection con = myconnection.getConnection()) {
		    	String query = "INSERT INTO adminlogin (name, email, password) VALUES (?, ?, ?)";

		        PreparedStatement ps = con.prepareStatement(query);
		        ps.setString(1, name);
		        ps.setString(2, mail);
		        ps.setString(3, password);;

		        int rows = ps.executeUpdate();
		        if (rows > 0) {
		            response.sendRedirect("Adminlogin.html"); // after registration, go to login
		        } else {
		            response.getWriter().println("<h3>Registration failed. Try again!</h3>");
		        }

		    } catch (Exception ex) {
		        ex.printStackTrace();
		        response.getWriter().println("<h3>Error: " + ex.getMessage() + "</h3>");
		    }
		}
}
