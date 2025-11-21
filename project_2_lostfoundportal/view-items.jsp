<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Item" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Items - Lost & Found Portal</title>

<link rel="stylesheet"
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css">
<link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.1/css/all.min.css"/>

<style>
    body {
        background: #f0f2f5;
        font-family: Arial, sans-serif;
    }
    .page-container {
        max-width: 1100px;
        margin: 40px auto;
    }
    .card {
        border-radius: 12px;
    }
    .card-header {
        background-color: #198754;
        color: white;
        font-size: 22px;
        font-weight: bold;
        text-align: center;
        padding: 15px;
    }
    h2 {
        margin: 0;
    }
</style>

</head>

<body>

<div class="page-container">

    <div class="card shadow">
        <div class="card-header">
            <i class="fa-solid fa-list"></i> All Lost & Found Items
        </div>

        <div class="card-body">

            <%
                List<Item> list = (List<Item>) request.getAttribute("items");
                if (list == null || list.isEmpty()) {
            %>

                <div class="alert alert-warning text-center">
                    No items found.  
                    <a href="add-item.jsp">Add an item</a>
                </div>

            <% } else { %>

            <table class="table table-bordered table-hover">
                <thead class="table-success">
                    <tr>
                        <th>ID</th>
                        <th>Type</th>
                        <th>Name</th>
                        <th>Description</th>
                        <th>Location</th>
                        <th>Contact</th>
                        <th style="width: 150px;">Actions</th>
                    </tr>
                </thead>

                <tbody>
                    <% for (Item item : list) { %>
                    <tr>
                        <td><%= item.getId() %></td>
                        <td><%= item.getType() %></td>
                        <td><%= item.getItemName() %></td>
                        <td><%= item.getDescription() %></td>
                        <td><%= item.getLocation() %></td>
                        <td><%= item.getContact() %></td>
                        <td>
                            <a href="update-item.jsp?id=<%= item.getId() %>"
                               class="btn btn-primary btn-sm">
                                <i class="fa-solid fa-pen-to-square"></i> Edit
                            </a>

                            <a href="delete?id=<%= item.getId() %>"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Delete this item?');">
                                <i class="fa-solid fa-trash"></i> Delete
                            </a>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>

            <% } %>

            <div class="text-center mt-3">
                <a href="add-item.jsp" class="btn btn-success btn-lg">
                    <i class="fa-solid fa-plus"></i> Add New Item
                </a>
                <a href="index.jsp" class="btn btn-secondary btn-lg">
                    <i class="fa-solid fa-arrow-left"></i> Back
                </a>
            </div>

        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
