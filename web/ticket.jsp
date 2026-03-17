<%@ page import="java.util.Date, java.text.SimpleDateFormat" %>

<%
String id = request.getParameter("id");
String name = request.getParameter("name");
String from = request.getParameter("from");
String to = request.getParameter("to");
String fare = request.getParameter("fare");

SimpleDateFormat sdf = new SimpleDateFormat("dd-MM-yyyy HH:mm");
String date = sdf.format(new Date());
%>

<html>

<head>

<meta charset="UTF-8">

<title>Metro Rail Ticket</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

/* Full screen */
html, body {
height: 100%;
margin: 0;
}

body {
display: flex;
flex-direction: column;
}

/* Layout */
.main-content {
flex: 1;
display: flex;
flex-direction: column;
}

/* Center */
.center-box {
flex: 1;
display: flex;
justify-content: center;
align-items: center;
}

/* Wrapper */
.ticket-wrapper{
width:100%;
}

/* Success message */
.success-msg{
text-align:center;
color:#198754;
font-weight:bold;
font-size:18px;
margin-bottom:10px;
}

/* Ticket */
.ticket-box{
max-width:400px;
width:100%;
border:2px dashed #333;
padding:18px;
border-radius:10px;
background:white;
margin:auto;
}

/* Header only center */
.ticket-header{
text-align:center;
font-weight:bold;
font-size:18px;
margin-bottom:10px;
color:#198754;
}

/* Text left */
.ticket-box p{
margin-bottom:5px;
text-align:left;
}

/* Print */
@media print{
nav,
footer,
.print-hide,
.success-msg{
display:none;
}

body{
background:white;
}

.ticket-box{
border:2px solid black;
}
}

</style>

<script>
function printTicket(){
window.print();
}
</script>

</head>

<body class="bg-light">

<div class="main-content">

<nav class="navbar navbar-dark bg-primary print-hide">
<div class="container-fluid">
<span class="navbar-brand">Dhaka Metro Rail</span>
<a class="btn btn-danger btn-sm" href="logout.jsp">Logout</a>
</div>
</nav>

<div class="center-box">

<div class="ticket-wrapper">

<!-- ? Success message -->
<div class="success-msg">
 Ticket Booked Successfully!
</div>

<!-- Card -->
<div class="ticket-box shadow">

<div class="ticket-header">
METRO RAIL TICKET
</div>

<hr class="my-2">

<p><b>Ticket ID:</b> <%= id %></p>
<p><b>Passenger:</b> <%= name %></p>
<p><b>From Station:</b> <%= from %></p>
<p><b>To Station:</b> <%= to %></p>
<p><b>Fare:</b> <%= fare %> BDT</p>
<p><b>Date:</b> <%= date %></p>

<hr class="my-2">

<div class="text-center print-hide mt-2">

<button class="btn btn-primary btn-sm me-2" onclick="printTicket()">Print</button>

<a class="btn btn-success btn-sm" href="booking.jsp">Book Another Ticket</a>

</div>

</div>

</div>

</div>

</div>

<footer class="text-center print-hide text-muted">
<hr>
<p>© 2026 Metro Rail Ticket System</p>
</footer>

</body>

</html>