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

	.form-container {
		width: 420px;
		margin: 60px auto;
	}

	.card {
		border-radius: 10px;
	}

	.card-header {
		background-color: #198754;
		color: white;
		font-size: 20px;
		text-align: center;
	}
</style>

</head>

<body>

<div class="form-container">

	<div class="card shadow">
		<div class="card-header">
			<i class="fa-solid fa-user-plus"></i> Register
		</div>

		<div class="card-body">

			<form action="<%= request.getContextPath() %>/register" method="post" novalidate>

				<div class="mb-3">
					<label class="form-label">Full Name</label>
					<input type="text" name="name" class="form-control" required>
				</div>

				<div class="mb-3">
					<label class="form-label">Email</label>
					<input type="email" name="email" class="form-control" required>
				</div>

				<div class="mb-3">
					<label class="form-label">Password</label>
					<input type="password" name="password" class="form-control" required>
					<small class="text-muted">Minimum 4 characters</small>
				</div>

				<button type="submit" class="btn btn-success w-100">
					Register
				</button>
			</form>

			<!-- Error / Success messages -->
			<%
				String err = request.getParameter("error");
				if ("empty".equals(err)) {
			%>
				<div class="alert alert-danger mt-3">Please fill all required fields.</div>
			<%
				} else if ("weakpass".equals(err)) {
			%>
				<div class="alert alert-danger mt-3">Password is too weak (min 4 characters).</div>
			<%
				} else if ("exists".equals(err)) {
			%>
				<div class="alert alert-warning mt-3">Email already registered. Try logging in.</div>
			<%
				} else if ("failed".equals(err)) {
			%>
				<div class="alert alert-danger mt-3">Registration failed. Please try again.</div>
			<%
				}
			%>

			<div class="text-center mt-3">
				Already have an account?
				<a href="<%= request.getContextPath() %>/login.jsp">Login</a>
			</div>

		</div>
	</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
