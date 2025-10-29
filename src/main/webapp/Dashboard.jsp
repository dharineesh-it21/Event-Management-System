<%@ page import="java.sql.*" %>
<%@ page import="com.myconnection" %>
<%
   String role = (String) session.getAttribute("role");
   if (role == null || !"admin".equals(role)) {
       response.sendRedirect("index.jsp");
       return;
   }
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Booking Dashboard</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container py-5 text-center">
  <h1 class="mb-4">User Booking Dashboard </h1>
  <p class="mb-4">Manage all bookings below.</p>
</div>

<div class="container">
  <div class="card shadow">
    <div class="card-body">
      <table class="table table-bordered table-striped">
        <thead class="table-dark">
          <tr>
            <th>ID</th>
             <th>User ID</th>
            <th>Event</th>
            <th>Name</th>
            <th>Phone</th>
            <th>Email</th>
            <th>Start Date</th>
            <th>End Date</th>
            <th>Members</th>
            <th>Amount</th>
            <th>Actions</th>
          </tr>
        </thead>
        <tbody>
          <%
            try (Connection con = myconnection.getConnection();
                 Statement st = con.createStatement();
                 ResultSet rs = st.executeQuery("SELECT * FROM bookings")) {

              while (rs.next()) {
          %>
          <tr>
            <td><%= rs.getInt("id") %></td>
              <td><%= rs.getInt("user_id") %></td>
            <td><%= rs.getString("eventName") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("phone") %></td>
            <td><%= rs.getString("email") %></td>
            <td><%= rs.getDate("booking_date") %></td>
            <td><%= rs.getDate("ending_date") %></td>
            <td><%= rs.getInt("members") %></td>
            <td><%= rs.getString("amount") %></td>
            <td>
              <!-- Edit Button (Modal) -->
              <button type="button" class="btn btn-sm btn-primary" 
                      data-bs-toggle="modal" 
                      data-bs-target="#editModal<%= rs.getInt("id") %>">
                Edit
              </button>

              <!-- Delete Button -->
              <form action="DeleteBooking" method="post" style="display:inline;">
                <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
                <button type="submit" class="btn btn-sm btn-danger" 
                        onclick="return confirm('Are you sure you want to delete this booking?');">
                  Delete
                </button>
              </form>
            </td>
          </tr>

          <!-- Edit Modal -->
          <div class="modal fade" id="editModal<%= rs.getInt("id") %>" tabindex="-1">
            <div class="modal-dialog">
              <div class="modal-content">
                <form action="UpdateBooking" method="post">
                  <div class="modal-header">
                    <h5 class="modal-title">Edit Booking</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                  </div>
                  <div class="modal-body">

                    <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
   
                 
                    <div class="mb-3">
                      <label>Event</label>
                      <input type="text" name="eventName" class="form-control" value="<%= rs.getString("eventName") %>">
                    </div>

                    <div class="mb-3">
                      <label>Name</label>
                      <input type="text" name="name" class="form-control" value="<%= rs.getString("name") %>">
                    </div>

                    <div class="mb-3">
                      <label>Phone</label>
                      <input type="text" name="phone" class="form-control" value="<%= rs.getString("phone") %>">
                    </div>

                    <div class="mb-3">
                      <label>Email</label>
                      <input type="email" name="email" class="form-control" value="<%= rs.getString("email") %>">
                    </div>

                    <div class="mb-3">
                      <label>Start Date</label>
                      <input type="date" name="booking_date" class="form-control" value="<%= rs.getDate("booking_date") %>">
                    </div>

                    <div class="mb-3">
                      <label>End Date</label>
                      <input type="date" name="ending_date" class="form-control" value="<%= rs.getDate("ending_date") %>">
                    </div>

                    <div class="mb-3">
                      <label>Members</label>
                      <input type="number" name="members" class="form-control" value="<%= rs.getInt("members") %>">
                    </div>

                    <div class="mb-3">
                      <label>Amount</label>
                      <input type="text" name="amount" class="form-control" value="<%= rs.getString("amount") %>">
                    </div>

                  </div>
                  <div class="modal-footer">
                    <button type="submit" class="btn btn-success">Update</button>
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                  </div>
                </form>
              </div>
            </div>
          </div>

          <%
              }
            } catch (Exception e) {
                out.println("<tr><td colspan='10' class='text-danger'>Error: " + e.getMessage() + "</td></tr>");
            }
          %>
        </tbody>
      </table>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
