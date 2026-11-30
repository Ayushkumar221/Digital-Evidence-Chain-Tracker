
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("adminUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f1f4f8;
        }
        header {
            background: #173b5e;
            color: white;
            padding: 20px;
            text-align: center;
        }
        .container {
            padding: 40px;
            text-align: center;
        }
        .card {
            background: white;
            display: inline-block;
            width: 220px;
            padding: 25px;
            margin: 15px;
            border-radius: 10px;
            box-shadow: 0 3px 12px #ccc;
        }
        a {
            display: inline-block;
            background: #174b70;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 5px;
        }
    </style>
</head>
<body>

<header>
    <h1>Digital Evidence Chain Tracker</h1>
    <p>Admin Dashboard</p>
</header>

<div class="container">
    <h2>Welcome, Admin!</h2>
    <p>You have successfully logged in.</p>

    <div class="card">
        <h3>Manage Cases</h3>
        <p>View and manage case records.</p>
         <a href="CasesServlet">Open Cases</a>
    </div>

    <div class="card">
        <h3>Manage Evidence</h3>
        <p>Track digital evidence records.</p>
         <a href="EvidenceServlet">Open Evidence</a>
    </div>

    <div class="card">
        <h3>Custody Records</h3>
        <p>Monitor evidence custody history.</p>
         <a href="CustodyServlet">Open Custody Records</a>
    </div>

    <br><br>
    <a href="LogoutServlet">Logout</a>
</div>

</body>
</html>
