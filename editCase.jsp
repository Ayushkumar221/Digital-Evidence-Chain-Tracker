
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
    <title>Update Case</title>
    <style>
        body {
            font-family: Arial;
            background: #f1f4f8;
            padding: 30px;
        }
        .container {
            width: 450px;
            margin: auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
        }
        input, textarea, select {
            width: 100%;
            padding: 10px;
            margin: 8px 0 15px;
            box-sizing: border-box;
        }
        button {
            background: #1565c0;
            color: white;
            padding: 12px;
            border: none;
            cursor: pointer;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Update Case</h2>

    <form action="EditCaseServlet" method="post">

        <input type="hidden" name="id"
               value="<%= request.getAttribute("id") %>">

        <label>Case Number</label>
        <input type="text" name="case_number"
               value="<%= request.getAttribute("number") %>" required>

        <label>Case Title</label>
        <input type="text" name="case_title"
               value="<%= request.getAttribute("title") %>" required>

        <label>Description</label>
        <textarea name="description" required><%= request.getAttribute("description") %></textarea>

        <label>Status</label>
        <select name="status">
            <option value="Open">Open</option>
            <option value="Under Investigation">Under Investigation</option>
            <option value="Closed">Closed</option>
        </select>

        <label>Created By (User ID)</label>
        <input type="number" name="created_by"
               value="<%= request.getAttribute("createdBy") %>" required>

        <button type="submit">Update Case</button>
    </form>
</div>

</body>
</html>
