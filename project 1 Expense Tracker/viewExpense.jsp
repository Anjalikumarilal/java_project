<%@ page import="java.util.List" %>
<%@ page import="com.expense.model.Expense" %>
<%@ page import="com.expense.model.User" %>

<%
    User u = (User) session.getAttribute("user");
    if (u == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Expense> list = (List<Expense>) request.getAttribute("expenses");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Your Expenses</title>

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.1/css/all.min.css"/>

<style>
	body { background:#f0f2f5; font-family: Arial; }
	.table-wrap { max-width: 1000px; margin: 40px auto; background: white; padding:20px; border-radius:10px; box-shadow:0 0 10px rgba(0,0,0,0.1); }
	h2 { text-align:center; margin-bottom:20px; }
</style>

</head>
<body>

<div class="table-wrap">

	<h2>Your Expenses</h2>

	<% if (list == null || list.isEmpty()) { %>

		<div class="alert alert-info text-center">
			No expenses found.  
			<a href="<%= request.getContextPath() %>/addExpense.jsp">Add your first expense</a>.
		</div>

	<% } else { %>

	<table class="table table-bordered table-striped table-hover">
		<thead class="table-success">
			<tr>
				<th>ID</th>
				<th>Title</th>
				<th>Category</th>
				<th>Amount (₹)</th>
				<th>Date</th>
				<th>Note</th>
				<th style="width: 150px;">Actions</th>
			</tr>
		</thead>

		<tbody>
			<% for (Expense e : list) { %>
			<tr>
				<td><%= e.getId() %></td>
				<td><%= e.getTitle() %></td>
				<td><%= e.getCategory() %></td>
				<td><%= e.getAmount() %></td>
				<td><%= e.getExpDate() %></td>
				<td><%= e.getNote() %></td>
				<td>
					<a href="<%= request.getContextPath() %>/edit?id=<%= e.getId() %>"
					   class="btn btn-primary btn-sm">
						<i class="fa-solid fa-pen-to-square"></i> Edit
					</a>

					<a href="<%= request.getContextPath() %>/delete?id=<%= e.getId() %>"
					   class="btn btn-danger btn-sm"
					   onclick="return confirm('Delete this expense?');">
						<i class="fa-solid fa-trash"></i> Delete
					</a>
				</td>
			</tr>
			<% } %>
		</tbody>

	</table>

	<% } %>

	<div class="text-center mt-3">
		<a href="<%= request.getContextPath() %>/addExpense.jsp" class="btn btn-success">
			<i class="fa-solid fa-plus"></i> Add Expense
		</a>
		<a href="<%= request.getContextPath() %>/dashboard.jsp" class="btn btn-secondary">
			<i class="fa-solid fa-arrow-left"></i> Back to Dashboard
		</a>
	</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
