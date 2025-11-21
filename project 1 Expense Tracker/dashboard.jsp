<%@ page import="com.expense.model.User" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
    User u = (User) session.getAttribute("user");
    if (u == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Dashboard - Daily Expense Tracker</title>
  <link rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.1/css/all.min.css"/>
  <style>
    body { background: #f0f2f5; font-family: Arial, sans-serif; }
    .dashboard-wrap { max-width: 860px; margin: 60px auto; padding: 0 12px; }
    .card { border-radius: 10px; }
    .brand-row { display:flex; align-items:center; gap:14px; justify-content:center; }
    .brand-row img { width:56px; height:56px; object-fit:contain; }
    .actions .btn { min-width:140px; }
    .welcome { font-size:1.25rem; font-weight:600; }
  </style>
</head>
<body>

<div class="dashboard-wrap">

  <div class="card shadow">
    <div class="card-body text-center">

      <!-- Logo + Title -->
      <div class="brand-row mb-3">
        <img src="<%= request.getContextPath() %>/static/images/logo.png" alt="Logo" onerror="this.style.display='none'"/>
        <div>
          <div style="font-size:24px; font-weight:700;">Daily Expense Tracker</div>
          <div class="text-muted">Simple & clean personal expense manager</div>
        </div>
      </div>

      <!-- Welcome -->
      <p class="welcome">Welcome, <%= u.getName() %></p>

      <!-- Action Buttons -->
      <div class="d-flex justify-content-center gap-3 actions my-3">
        <a href="<%= request.getContextPath() %>/addExpense.jsp" class="btn btn-success btn-lg">
          <i class="fa-solid fa-plus"></i> Add Expense
        </a>

        <a href="<%= request.getContextPath() %>/view" class="btn btn-primary btn-lg">
          <i class="fa-solid fa-list"></i> View Expenses
        </a>

        <a href="<%= request.getContextPath() %>/logout" class="btn btn-outline-secondary btn-lg">
          <i class="fa-solid fa-right-from-bracket"></i> Logout
        </a>
      </div>

      <!-- Quick links or info -->
      <div class="text-muted small">
        Manage your expenses — add items, edit or delete them and view history.
      </div>

    </div>
  </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
