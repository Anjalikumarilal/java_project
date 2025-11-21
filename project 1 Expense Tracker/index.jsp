<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet"
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css"
    crossorigin="anonymous">

<link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.1/css/all.min.css"
    crossorigin="anonymous" referrerpolicy="no-referrer"/>

<style>
    /* make all nav links white */
    .navbar .nav-link {
        color: white !important;
        font-weight: 500;
    }

    .navbar .nav-link:hover {
        color: #e2e2e2 !important;
    }

    /* brand color fix */
    .navbar-brand {
        color: white !important;
        font-weight: bold;
        font-size: 22px;
    }

    /* spacing fix */
    .nav-separator {
        margin: 0 10px;
        color: white;
        font-weight: bold;
    }
</style>
</head>

<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-success">
    <div class="container-fluid">

        <a class="navbar-brand" href="#">
            <i class="fa-solid fa-money-check"></i> Daily Expense Tracker
        </a>

        <button class="navbar-toggler" type="button"
            data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarSupportedContent">

            <!-- Left items -->
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                
            </ul>

            <!-- Right items -->
            <ul class="navbar-nav mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link" href="login.jsp">
                        <i class="fa-solid fa-right-to-bracket"></i> Login
                    </a>
                </li>

                <span class="nav-separator">|</span>

                <li class="nav-item">
                    <a class="nav-link" href="register.jsp">
                        <i class="fa-solid fa-user-plus"></i> Register
                    </a>
                </li>
            </ul>

        </div>
    </div>
</nav>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
