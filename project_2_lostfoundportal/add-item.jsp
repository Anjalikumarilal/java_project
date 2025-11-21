<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Lost/Found Item</title>

<link rel="stylesheet"
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css">
<link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.1/css/all.min.css"/>

<style>
    body {
        background: #f0f2f5;
        font-family: Arial, sans-serif;
    }
    .form-box {
        max-width: 650px;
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

<div class="form-box">
    <div class="card shadow">

        <div class="card-header">
            <i class="fa-solid fa-plus"></i> Add Lost / Found Item
        </div>

        <div class="card-body">

            <form action="add" method="post" novalidate>

                <!-- TYPE -->
                <div class="mb-3">
                    <label class="form-label">Item Type</label>
                    <select name="type" class="form-select" required>
                        <option value="Lost">Lost</option>
                        <option value="Found">Found</option>
                    </select>
                </div>

                <!-- NAME -->
                <div class="mb-3">
                    <label class="form-label">Item Name</label>
                    <input type="text" name="item_name" class="form-control"
                           placeholder="Enter item name" required>
                </div>

                <!-- DESCRIPTION -->
                <div class="mb-3">
                    <label class="form-label">Description</label>
                    <textarea name="description" class="form-control" rows="3"
                              placeholder="Describe the item"></textarea>
                </div>

                <!-- LOCATION -->
                <div class="mb-3">
                    <label class="form-label">Location</label>
                    <input type="text" name="location" class="form-control"
                           placeholder="Where was it lost/found?">
                </div>

                <!-- CONTACT -->
                <div class="mb-3">
                    <label class="form-label">Contact Information</label>
                    <input type="text" name="contact" class="form-control"
                           placeholder="Phone / Email for contact">
                </div>

                <button type="submit" class="btn btn-success w-100">
                    <i class="fa-solid fa-check"></i> Submit Item
                </button>
            </form>

            <div class="text-center mt-3">
                <a href="index.jsp" class="btn btn-secondary btn-sm">
                    <i class="fa-solid fa-arrow-left"></i> Back to Home
                </a>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
