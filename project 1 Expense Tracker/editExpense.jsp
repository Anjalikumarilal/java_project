<%@ page import="com.expense.model.Expense" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
    Expense e = (Expense) request.getAttribute("exp");
    if (e == null) {
        // if attribute missing, redirect to view page (prevents NPE when user opens JSP directly)
        response.sendRedirect(request.getContextPath() + "/view");
        return;
    }
    String formattedDate = "";
    try {
        java.sql.Date d = e.getExpDate();
        if (d != null) formattedDate = new SimpleDateFormat("yyyy-MM-dd").format(d);
    } catch (Exception ignored) { }
%>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8"/>
  <title>Edit Expense</title>

  <link rel="stylesheet"
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.1/css/all.min.css"/>
  <style>
    body { background:#f0f2f5; font-family: Arial, sans-serif; }
    .form-wrap { max-width:720px; margin:40px auto; padding:12px; }
    .card { border-radius:10px; }
  </style>
</head>
<body>

<div class="form-wrap">
  <div class="card shadow">
    <div class="card-header bg-primary text-white">
      <i class="fa-solid fa-edit"></i> Edit Expense
    </div>

    <div class="card-body">
      <form action="<%= request.getContextPath() %>/edit" method="post" novalidate>

        <input type="hidden" name="id" value="<%= e.getId() %>" />

        <div class="mb-3">
          <label class="form-label">Title <span class="text-danger">*</span></label>
          <input type="text" name="title" class="form-control" required value="<%= e.getTitle() %>">
        </div>

        <div class="mb-3">
          <label class="form-label">Category</label>
          <input type="text" name="category" class="form-control" value="<%= e.getCategory() %>">
        </div>

        <div class="mb-3">
          <label class="form-label">Amount <span class="text-danger">*</span></label>
          <input type="number" step="0.01" name="amount" class="form-control" required value="<%= e.getAmount() %>">
        </div>

        <div class="mb-3">
          <label class="form-label">Date <span class="text-danger">*</span></label>
          <input type="date" name="exp_date" class="form-control" required value="<%= formattedDate %>">
        </div>

        <div class="mb-3">
          <label class="form-label">Note</label>
          <input type="text" name="note" class="form-control" value="<%= e.getNote() %>">
        </div>

        <div class="d-flex gap-2">
          <button type="submit" class="btn btn-primary">
            <i class="fa-solid fa-save"></i> Update
          </button>
          <a href="<%= request.getContextPath() %>/view" class="btn btn-outline-secondary">Cancel</a>
        </div>

      </form>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
