<%@ page import="java.sql.*" %>
<%@ page import="com.myconnection" %>
<%
    Integer userId = (Integer) session.getAttribute("userId");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Bookings</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container py-5 text-center">
  <h1>My Booking Dashboard</h1>
  <p>Only your bookings are shown here.</p>
</div>

<div class="container">
  <div class="card shadow">
    <div class="card-body">
      <table class="table table-bordered table-striped">
        <thead class="table-dark">
          <tr>
            <th>ID</th>
            <th>Event</th>
            <th>Name</th>
            <th>Phone</th>
            <th>Email</th>
            <th>Start Date</th>
            <th>End Date</th>
            <th>Members</th>
            <th>Amount</th>
          </tr>
        </thead>
        <tbody>
<%
try (Connection con = myconnection.getConnection();
     PreparedStatement ps = con.prepareStatement("SELECT * FROM bookings WHERE user_id = ?")) {

    ps.setInt(1, userId);
    ResultSet rs = ps.executeQuery();

    while (rs.next()) {
%>
          <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("eventName") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("phone") %></td>
            <td><%= rs.getString("email") %></td>
            <td><%= rs.getDate("booking_date") %></td>
            <td><%= rs.getDate("ending_date") %></td>
            <td><%= rs.getInt("members") %></td>
            <td><%= rs.getString("amount") %></td>
          </tr>
<%
    }
    rs.close();
} catch (Exception e) {
    out.println("<tr><td colspan='9' class='text-danger'>Error: " + e.getMessage() + "</td></tr>");
}
%>
        </tbody>
      </table>
    </div>
  </div>
</div>
</body>
</html>
