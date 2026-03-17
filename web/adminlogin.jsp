<html>

<head>

<meta charset="UTF-8">

<title>Admin Login</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

/* Full height layout */
html, body{
height:100%;
margin:0;
}

/* Flex column */
body{
display:flex;
flex-direction:column;
background:#f8f9fa;
font-family:Arial;
}

/* Center content */
.main-content{
flex:1;
display:flex;
align-items:center;
justify-content:center;
}

/* Card */
.login-card{
width:420px;
padding:40px;
border-radius:12px;
background:white;
box-shadow:0 10px 25px rgba(0,0,0,0.2);
}

.title{
text-align:center;
margin-bottom:25px;
font-weight:bold;
}

</style>

</head>

<body>

<div class="main-content">

<div class="login-card">

<h3 class="title">Admin Login</h3>

<form action="AdminLoginServlet" method="post">

<div class="mb-3">

<label class="form-label">Email</label>

<input type="email" name="email" class="form-control" required>

</div>

<div class="mb-3">

<label class="form-label">Password</label>

<input type="password" name="password" class="form-control" required>

</div>

<div class="d-grid">

<button class="btn btn-dark">Login</button>

</div>

</form>

<br>

<div class="text-center">

<a href="index.jsp">Back to Home</a>

</div>

</div>

</div>

<!-- Footer -->
<footer class="text-center mt-3">

<hr>

<p>© 2026 Metro Rail Ticket System</p>

</footer>

</body>

</html>