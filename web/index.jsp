<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>

<head>
<meta charset="UTF-8">

<title>Dhaka Metro Rail Ticket System</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

/* Full height */
html, body{
height:100%;
margin:0;
}

body{
display:flex;
flex-direction:column;
background: linear-gradient(135deg,#0d6efd,#0dcaf0);
font-family:Arial;
color:white;
}

/* Center content */
.main-content{
flex:1;
display:flex;
align-items:center;
justify-content:center;
}

/* LANDSCAPE BOX */
.main-box{
text-align:center;
background:rgba(0,0,0,0.4);
padding:50px;
border-radius:12px;
box-shadow:0 10px 30px rgba(0,0,0,0.3);
width:80%;
max-width:1000px;
}

/* Welcome */
.welcome{
font-size:28px;
font-weight:bold;
margin-bottom:10px;
background: linear-gradient(45deg,#ffc107,#ff5722);
-webkit-background-clip: text;
-webkit-text-fill-color: transparent;
}

/* Title (one line) */
.main-title{
font-size:36px;
font-weight:bold;
margin-bottom:10px;
white-space:nowrap;
}

/* Subtitle */
.subtitle{
font-size:18px;
margin-bottom:30px;
}

.subtitle span{
margin:0 10px;
font-weight:500;
}

/* BUTTON ROW */
.button-group{
display:flex;
justify-content:center;
gap:15px;
flex-wrap:wrap;
}

/* Buttons */
.btn-lg{
padding:12px 28px;
font-size:16px;
}

/* Responsive */
@media(max-width:768px){
.main-box{
width:95%;
padding:30px;
}
.main-title{
font-size:26px;
white-space:normal;
}
}

</style>

</head>

<body>

<div class="main-content">

<div class="main-box">

<div class="welcome">
🚇 Welcome
</div>

<div class="main-title">
Dhaka Metro Rail Ticket System
</div>

<div class="subtitle">
• <span>Fast</span> • <span>Secure</span> • <span>Easy Ticket Booking</span>
</div>

<!-- SAME LINE BUTTONS -->

<div class="button-group">

<a href="admin.jsp" class="btn btn-warning btn-lg">
Admin Panel
</a>

<a href="login.jsp" class="btn btn-light btn-lg">
User Login
</a>

<a href="register.jsp" class="btn btn-success btn-lg">
Register
</a>

</div>

</div>

</div>

<!-- Footer -->
<footer class="text-center text-white">
<hr>
<p>© 2026 Metro Rail Ticket System</p>
</footer>

</body>

</html>