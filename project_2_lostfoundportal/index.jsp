<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Lost & Found Portal</title>

<link rel="stylesheet"
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css">
<link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.1/css/all.min.css"/>

<style>
    body {
        background: #f0f2f5;
        font-family: Arial, sans-serif;
    }
    .container-box {
        max-width: 600px;
        margin: 80px auto;
    }
    .card {
        border-radius: 12px;
    }
    h2 {
        font-weight: 700;
        text-align: center;
    }
</style>

</head>

<body>

<div class="container-box">
    <div class="card shadow">
        <div class="card-body text-center">

            <h2><i class="fa-solid fa-magnifying-glass"></i> Lost & Found Portal</h2>
            <p class="text-muted mb-4">
                Report lost items or search for items found by others.
            </p>

            <div class="d-grid gap-3">
                <a href="add-item.jsp" class="btn btn-success btn-lg">
                    <i class="fa-solid fa-plus"></i> Add Lost/Found Item
                </a>

                <a href="view" class="btn btn-primary btn-lg">
                    <i class="fa-solid fa-eye"></i> View All Items
                </a>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
