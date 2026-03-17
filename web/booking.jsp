
<%@ page session="true" %>

<%
String user = (String) session.getAttribute("name");

if(user == null){
response.sendRedirect("login.jsp");
}
%>

<html>

<head>

<title>Metro Rail Ticket Booking</title>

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
.center-box{
flex:1;
display:flex;
justify-content:center;
align-items:center;
}

/* Compact card */
.card{
max-width:420px;
width:100%;
padding:15px !important;
border-radius:10px;
}

/* Reduce spacing */
h3{
font-size:20px;
margin-bottom:15px !important;
}

.form-label{
margin-bottom:3px;
}

select, input{
padding:6px !important;
}

#fare{
font-size:16px;
margin:10px 0;
}

</style>

<script>

var stations = [
"Uttara North","Uttara Center","Uttara South","Pallabi","Mirpur 11",
"Mirpur 10","Kazipara","Shewrapara","Agargaon","Farmgate",
"Karwan Bazar","Shahbagh","Dhaka University",
"Bangladesh Secretariat","Motijheel"
];

function updateStations(){

var from = document.getElementById("from").value;
var to = document.getElementById("to").value;

var fromSelect = document.getElementById("from");
var toSelect = document.getElementById("to");

for(var i=0;i<toSelect.options.length;i++){
toSelect.options[i].style.display =
(toSelect.options[i].value == from) ? "none" : "block";
}

for(var i=0;i<fromSelect.options.length;i++){
fromSelect.options[i].style.display =
(fromSelect.options[i].value == to) ? "none" : "block";
}

calculateFare();
}

function calculateFare(){

var from = document.getElementById("from").value;
var to = document.getElementById("to").value;

var distance = Math.abs(stations.indexOf(from) - stations.indexOf(to));
var fare = distance * 10;

document.getElementById("fare").innerHTML = "Fare: " + fare + " BDT";
}

</script>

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

<div class="card shadow">

<h3 class="text-center">Metro Rail Booking</h3>

<form action="BookingServlet" method="post">

    <label class="form-label"><b>Passenger:</b></label>
<input class="form-control" type="text" name="name" value="<%= user %>" readonly>

<div class="mt-2">
<label class="form-label">><b>From Station:</b></label>
<select class="form-control" name="from_station" id="from" onchange="updateStations()">

<option>Uttara North</option>
<option>Uttara Center</option>
<option>Uttara South</option>
<option>Pallabi</option>
<option>Mirpur 11</option>
<option>Mirpur 10</option>
<option>Kazipara</option>
<option>Shewrapara</option>
<option>Agargaon</option>
<option>Farmgate</option>
<option>Karwan Bazar</option>
<option>Shahbagh</option>
<option>Dhaka University</option>
<option>Bangladesh Secretariat</option>
<option>Motijheel</option>

</select>
</div>

<div class="mt-2">
<label class="form-label">><b>To Station:</b></label>
<select class="form-control" name="to_station" id="to" onchange="updateStations()">

<option>Uttara North</option>
<option>Uttara Center</option>
<option>Uttara South</option>
<option>Pallabi</option>
<option>Mirpur 11</option>
<option>Mirpur 10</option>
<option>Kazipara</option>
<option>Shewrapara</option>
<option>Agargaon</option>
<option>Farmgate</option>
<option>Karwan Bazar</option>
<option>Shahbagh</option>
<option>Dhaka University</option>
<option>Bangladesh Secretariat</option>
<option>Motijheel</option>

</select>
</div>

<h5 class="text-center text-success" id="fare">Fare: 0 BDT</h5>

<div class="text-center mt-2">
<button class="btn btn-success btn-sm"><b>Book Ticket</b></button>
</div>

</form>

<div class="text-center mt-2">
<button class="btn btn-secondary btn-sm" onclick="history.back()">Back</button>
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