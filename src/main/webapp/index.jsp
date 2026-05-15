<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Login Perpustakaan</title>

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

<link rel="stylesheet"
href="css/style.css">

</head>
<body class="bg-light">

<div class="container">

<div class="row justify-content-center mt-5">

<div class="col-md-4">

<div class="card-box">

<h2 class="text-center mb-4">
LOGIN ADMIN
</h2>

<form action="LoginServlet"
method="post">

<div class="mb-3">

<label>Username</label>

<input type="text"
name="username"
class="form-control">

</div>

<div class="mb-3">

<label>Password</label>

<input type="password"
name="password"
class="form-control">

</div>

<button type="submit"
class="btn btn-primary w-100">

Login

</button>

</form>

</div>

</div>

</div>

</div>

</body>
</html>