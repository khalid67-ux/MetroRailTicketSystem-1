<%@ page session="true" %>

<%
String name = request.getParameter("name");
String from = request.getParameter("from");
String to = request.getParameter("to");
String fare = request.getParameter("fare");
String id = request.getParameter("id");
%>

<html>

<head>

<title>Payment</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

html, body {
height: 100%;
margin: 0;
}

body {
display: flex;
flex-direction: column;
}

.main-content {
flex: 1;
display: flex;
flex-direction: column;
}

/* Center everything */
.center-box {
flex: 1;
display: flex;
justify-content: center;
align-items: center;
}

/* Compact card */
.card {
border-radius: 10px;
}

/* Small text spacing */
p {
margin-bottom: 5px;
}

</style>

</head>

<body class="bg-light">

<div class="main-content">

<!-- Navbar -->
<nav class="navbar navbar-dark bg-primary">
<div class="container-fluid">
<span class="navbar-brand">Dhaka Metro Rail</span>
<a class="btn btn-danger btn-sm" href="logout.jsp">Logout</a>
</div>
</nav>

<!-- Center Content -->
<div class="center-box">

<div class="card shadow p-3" style="max-width:450px; width:100%;">

<h4 class="text-center mb-3">Select Payment Method</h4>

<p><b>Passenger:</b> <%= name %></p>
<p><b>From Station:</b> <%= from %></p>
<p><b>To Station:</b> <%= to %></p>
<p><b>Fare:</b> <%= fare %> BDT</p>

<hr class="my-2">

<div class="d-grid gap-2">

<a class="btn btn-success btn-sm"
href="ticket.jsp?id=<%=id%>&name=<%=name%>&from=<%=from%>&to=<%=to%>&fare=<%=fare%>">

Pay with bKash

</a>

<a class="btn btn-warning btn-sm"
href="ticket.jsp?id=<%=id%>&name=<%=name%>&from=<%=from%>&to=<%=to%>&fare=<%=fare%>">

Pay with Nagad

</a>

</div>

<div class="text-center mt-2">
<button class="btn btn-secondary btn-sm" onclick="history.back()"> Back</button>
</div>

</div>

</div>

</div>

<!-- Footer -->
<footer class="text-center text-muted">
<hr>
<p>© 2026 Metro Rail Ticket System</p>
</footer>

</body>

</html>