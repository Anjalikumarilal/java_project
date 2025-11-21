<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Item</title>

<link rel="stylesheet"
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css">
<link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.1/css/all.min.css"/>

<style>
    body {
        background: #f0f2f5;
        font-family: Arial, sans-serif;
    }
    .update-box {
        max-width: 600px;
        margin: 60px auto;
    }
    .card {
        border-radius: 12px;
    }
    .card-header {
        background-color: #198754;
        color: white;
        font-size: 22px;
        text-align: center;
        padding: 15px;
        border-radius: 12px 12px 0 0;
    }
</style>

</head>

<body>

<%
    int id = Integer.parseInt(request.getParameter("id"));
%>

<div class="update-box">
    <div class="card shadow">

        <div class="card-header">
            <i class="fa-solid fa-pen-to-square"></i> Update Item
        </div>

        <div class="card-body">

            <form action="update" method="post">

                <input type="hidden" name="id" value="<%= id %>">

                <div class="mb-3">
                    <label class="form-label">New Description</label>
                    <textarea name="description" class="form-control" rows="3"
                              placeholder="Enter updated description"></textarea>
                </div>

                <div class="mb-3">
                    <label class="form-label">New Contact</label>
                    <input type="text" name="contact" class="form-control"
                           placeholder="Enter updated contact info">
                </div>

                <button type="submit" class="btn btn-success w-100">
                    <i class="fa-solid fa-check"></i> Update
                </button>
            </form>

            <div class="text-center mt-3">
                <a href="view" class="btn btn-secondary btn-sm">
                    <i class="fa-solid fa-arrow-left"></i> Back to Items
                </a>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
