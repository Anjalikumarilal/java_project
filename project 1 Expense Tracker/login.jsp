<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css">

<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.1/css/all.min.css"/>

<style>
	body {
		background: #f0f2f5;
		font-family: Arial, sans-serif;
	}

	.login-container {
		width: 400px;
		margin: 80px auto;
	}

	.card {
		border-radius: 10px;
	}

	.card-header {
		background-color: #198754;
		color: white;
		font-size: 22px;
		text-align: center;
	}
</style>

</head>

<body>

<div class="login-container">

	<div class="card shadow">
		<div class="card-header">
			<i class="fa-solid fa-right-to-bracket"></i> Login
		</div>

		<div class="card-body">

			<form action="login" method="post">

				<div class="mb-3">
					<label class="form-label">Email</label>
					<input type="text" name="email" class="form-control" required>
				</div>

				<div class="mb-3">
					<label class="form-label">Password</label>
					<input type="password" name="password" class="form-control" required>
				</div>

				<button type="submit" class="btn btn-success w-100">
					Login
				</button>
			</form>

			<!-- Error success messages -->
			<%
				if (request.getParameter("error") != null) {
			%>
				<div class="alert alert-danger mt-3">
					Invalid email or password!
				</div>
			<%
				} else if (request.getParameter("registered") != null) {
			%>
				<div class="alert alert-success mt-3">
					Registration successful. Please login.
				</div>
			<%
				}
			%>

			<div class="text-center mt-3">
				Don't have an account?
				<a href="register.jsp">Register</a>
			</div>

		</div>
	</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
