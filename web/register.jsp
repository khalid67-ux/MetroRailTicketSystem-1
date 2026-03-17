<html>

<head>

<title>User Registration</title>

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
justify-content: center;
align-items: center;
}

</style>

</head>

<body class="bg-light">

<div class="main-content">

<div class="container">

<div class="row justify-content-center">

<div class="col-md-4">

<div class="card shadow p-4">

<h3 class="text-center mb-4">User Registration</h3>

<!-- Success Message -->

<%
if(request.getParameter("success")!=null){
%>

<div class="alert alert-success text-center">
Registration Successful! Please Login
</div>

<%
}
%>

<form action="RegisterServlet" method="post">

<div class="mb-3">
<label class="form-label">Name</label>
<input type="text" class="form-control" name="name" required>
</div>

<div class="mb-3">
<label class="form-label">Email</label>
<input type="email" class="form-control" name="email" required>
</div>

<div class="mb-3">
<label class="form-label">Password</label>
<input type="password" class="form-control" name="password" required>
</div>

<div class="text-center">
<button class="btn btn-success w-100">Register</button>
</div>

</form>

<br>

<div class="text-center">
<p>Already have an account? <a href="login.jsp">Login</a></p>
</div>

</div>

</div>

</div>

</div>

</div>

<!-- Footer -->

<footer class="text-center text-muted mt-3">
<hr>
<p>© 2026 Metro Rail Ticket System</p>
</footer>

</body>

</html>