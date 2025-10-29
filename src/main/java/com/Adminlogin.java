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
import java.sql.ResultSet;

/**
 * Servlet implementation class Adminlogin
 */
@WebServlet("/Adminlogin")
public class Adminlogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Adminlogin() {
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
		  String mail = request.getParameter("email");
		    String password = request.getParameter("pass");
		    System.out.print("called");
		    try (Connection con = myconnection.getConnection()) {
		    	String query = "SELECT * FROM adminlogin WHERE email=? AND password=?";


		        PreparedStatement ps = con.prepareStatement(query);
		        ps.setString(1, mail);
		        ps.setString(2, password);
		        ResultSet rs = ps.executeQuery();
		        if (rs.next()) {
		            int userId = rs.getInt("id"); // get user's unique id

		            HttpSession session = request.getSession();
		            session.setAttribute("userId", userId);
		            session.setAttribute("userEmail", mail);
		            session.setAttribute("role", "admin");

		            // Redirect to main page
		            response.sendRedirect("index.jsp");
		        }else {
		            // Invalid login → forward back to login page with error
		            request.setAttribute("error", "Invalid Email or Password");
		            request.getRequestDispatcher("Adminlogin.html").forward(request, response);
		        }
		    } catch (Exception ex) {
		        ex.printStackTrace();
		        response.getWriter().println("<h3>Error: " + ex.getMessage() + "</h3>");
		    }
}
}
