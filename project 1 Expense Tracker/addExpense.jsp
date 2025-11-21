<%@ page import="com.expense.model.User" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
    User u = (User) session.getAttribute("user");
    if (u == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String error = request.getParameter("error");
    String msg = null;
    if ("empty".equals(error)) msg = "Please fill all required fields.";
    else if ("amount".equals(error)) msg = "Amount must be a valid number.";
    else if ("date".equals(error)) msg = "Date is invalid. Use yyyy-MM-dd.";

    // preserve previously entered values if servlet redirected back with them
    String prevTitle = request.getParameter("title") != null ? request.getParameter("title") : "";
    String prevCategory = request.getParameter("category") != null ? request.getParameter("category") : "";
    String prevAmount = request.getParameter("amount") != null ? request.getParameter("amount") : "";
    String prevDate = request.getParameter("exp_date") != null ? request.getParameter("exp_date") : "";
    String prevNote = request.getParameter("note") != null ? request.getParameter("note") : "";
%>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8"/>
  <title>Add Expense</title>

  <link rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.1/css/all.min.css"/>

  <style>
    body { background: #f0f2f5; font-family: Arial, sans-serif; }
    .form-wrap { max-width: 720px; margin: 40px auto; padding: 0 12px; }
    .card { border-radius: 10px; }
  </style>
</head>
<body>

<div class="form-wrap">
  <div class="card shadow">
    <div class="card-header bg-success text-white">
      <i class="fa-solid fa-plus"></i> Add Expense
    </div>

    <div class="card-body">
      <% if (msg != null) { %>
        <div class="alert alert-danger"><%= msg %></div>
      <% } %>

      <form action="<%= request.getContextPath() %>/add" method="post" novalidate>
        <div class="mb-3">
          <label class="form-label">Title <span class="text-danger">*</span></label>
          <input type="text" name="title" class="form-control" required value="<%= prevTitle %>">
        </div>

        <div class="mb-3">
          <label class="form-label">Category</label>
          <input type="text" name="category" class="form-control" value="<%= prevCategory %>">
        </div>

        <div class="mb-3">
          <label class="form-label">Amount <span class="text-danger">*</span></label>
          <input type="number" step="0.01" name="amount" class="form-control" required value="<%= prevAmount %>">
        </div>

        <div class="mb-3">
          <label class="form-label">Date <span class="text-danger">*</span></label>
          <input type="date" name="exp_date" class="form-control" required value="<%= prevDate %>">
        </div>

        <div class="mb-3">
          <label class="form-label">Note</label>
          <input type="text" name="note" class="form-control" value="<%= prevNote %>">
        </div>

        <div class="d-flex gap-2">
          <button type="submit" class="btn btn-success">
            <i class="fa-solid fa-floppy-disk"></i> Save
          </button>
          <a href="<%= request.getContextPath() %>/viewEXpense.jsp" class="btn btn-outline-secondary">Cancel</a>
        </div>
      </form>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
