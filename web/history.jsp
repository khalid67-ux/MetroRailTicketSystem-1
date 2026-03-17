<%@ page import="java.sql.*" %>
<%@ page session="true" %>

<%
String user = (String) session.getAttribute("name");

if(user == null){
response.sendRedirect("login.jsp");
}
%>

<html>

<head>

<title>My Ticket History</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

</head>

<body class="bg-light">

<!-- Navbar -->

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">

<div class="container-fluid">

<a class="navbar-brand" href="#">Dhaka Metro Rail</a>

<div>


<a class="btn btn-danger" href="logout.jsp">Logout</a>

</div>

</div>

</nav>


<div class="container mt-5">

<h2 class="text-center mb-4">My Ticket History</h2>

<div class="card shadow p-3">

<table class="table table-bordered table-striped">

<thead class="table-dark">

<tr>

<th>Ticket ID</th>
<th>From</th>
<th>To</th>
<th>Fare</th>
<th>Date</th>

</tr>

</thead>

<tbody>

<%

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection conn = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/metrorail",
"root",
"khalid"
);

String query = "SELECT * FROM tickets WHERE name=?";

PreparedStatement ps = conn.prepareStatement(query);

ps.setString(1,user);

ResultSet rs = ps.executeQuery();

while(rs.next()){

%>

<tr>

<td><%= rs.getInt("id") %></td>
<td><%= rs.getString("from_station") %></td>
<td><%= rs.getString("to_station") %></td>
<td><%= rs.getInt("fare") %> BDT</td>
<td><%= rs.getTimestamp("booking_date") %></td>

</tr>

<%

}

conn.close();

}catch(Exception e){
e.printStackTrace();
}

%>

</tbody>

</table>

</div>

</div>


<div class="text-center mt-3">

<button class="btn btn-secondary" onclick="history.back()">Back</button>

</div>


<footer class="text-center mt-5">

<hr>

<p>© 2026 Metro Rail Ticket System</p>

</footer>

</body>

</html>