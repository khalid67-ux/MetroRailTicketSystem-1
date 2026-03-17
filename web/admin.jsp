<%@ page import="java.sql.*,java.text.SimpleDateFormat,java.util.Date"%>

<%
String admin = (String) session.getAttribute("admin");

if(admin == null){
response.sendRedirect("adminlogin.jsp");
}
%>

<html>

<head>

<title>Admin Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
background: linear-gradient(to right, #dfe9f3, #ffffff);
}

/*  Dashboard Box */
.dashboard-box{
background: white;
padding: 30px;
border-radius: 15px;
box-shadow: 0 10px 25px rgba(0,0,0,0.1);
margin-top: 30px;
}

/* Title Style */
.title{
color:#0d6efd;
font-weight:bold;
}
</style>

</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-dark bg-dark">
<div class="container-fluid">
<span class="navbar-brand">Dhaka Metro Rail Admin Panel</span>

<div>
<a href="adminlogout.jsp" class="btn btn-danger">Logout</a>
</div>

</div>
</nav>

<div class="container">

<!--  MAIN BOX -->
<div class="dashboard-box">

<h2 class="text-center title mb-3">Admin Dashboard</h2>

<%
SimpleDateFormat sdf = new SimpleDateFormat("dd MMMM yyyy");
String today = sdf.format(new Date());

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/metrorail","root","khalid");

Statement st = con.createStatement();

/* total count */
ResultSet rs = st.executeQuery("select * from tickets");

int total=0;

while(rs.next()){
total++;
}
%>

<p class="text-center text-muted"> Date: <%= today %></p>

<h4 class="text-center text-success mb-4">
Total Tickets Sold: <%= total %>
</h4>

<!-- Table Card -->
<div class="card shadow">

<div class="card-header bg-dark text-white text-center">
 Ticket List
</div>

<div class="card-body">

<table class="table table-hover table-bordered text-center">

<tr class="table-dark">
<th>ID</th>
<th>Passenger</th>
<th>From</th>
<th>To</th>
<th>Fare</th>
</tr>

<%
ResultSet rs2 = st.executeQuery("select * from tickets");

while(rs2.next()){
%>

<tr>
<td><%= rs2.getInt("id") %></td>
<td><%= rs2.getString("name") %></td>
<td><%= rs2.getString("from_station") %></td>
<td><%= rs2.getString("to_station") %></td>
<td><%= rs2.getInt("fare") %></td>
</tr>

<%
}
%>

</table>

</div>

</div>

</div> <!-- box end -->

</div>

</body>

</html>