<%@ page session="true" %>

<%
String user = (String) session.getAttribute("name");

if(user == null){
response.sendRedirect("login.jsp");
}
%>

<html>

<head>

<title>Metro Rail Ticket System</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

</head>

<body>

<!-- Navbar -->

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">

<div class="container-fluid">

<a class="navbar-brand" href="#">Dhaka Metro Rail</a>

<div>

<a class="btn btn-danger" href="logout.jsp">Logout</a>

</div>

</div>

</nav>


<!-- Main Content -->

<div class="container text-center mt-5">

<h1>Welcome <%= user %></h1>

<h4 class="text-muted">Metro Rail Ticket System</h4>

<br><br>

<div class="card p-4 shadow" style="max-width:500px; margin:auto;">

<h5>Quick Actions</h5>

<br>

<a class="btn btn-primary m-2" href="booking.jsp">Book Metro Ticket</a>

<a class="btn btn-success m-2" href="history.jsp">My Tickets</a>

</div>

</div>


<!-- Footer -->

<footer class="text-center mt-5">

<hr>

<p>© 2026 Metro Rail Ticket System</p>

</footer>

</body>

</html>