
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
    <title>Update Evidence</title>
    <style>
        body {
            font-family: Arial;
            background: #f2f4f7;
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
    <h2>Update Evidence</h2>

    <form action="EditEvidenceServlet" method="post">

        <input type="hidden" name="id" value="<%= request.getAttribute("id") %>">

        <label>Case ID</label>
        <input type="number" name="case_id"
               value="<%= request.getAttribute("caseId") %>" required>

        <label>Evidence Type</label>
        <input type="text" name="evidence_type"
               value="<%= request.getAttribute("evidenceType") %>" required>

        <label>Description</label>
        <textarea name="description" required><%= request.getAttribute("description") %></textarea>

        <label>Submitted By (User ID)</label>
        <input type="number" name="submitted_by"
               value="<%= request.getAttribute("submittedBy") %>" required>

        <label>Status</label>
        <select name="status">
            <option value="Submitted">Submitted</option>
            <option value="Under Review">Under Review</option>
            <option value="Verified">Verified</option>
            <option value="Rejected">Rejected</option>
        </select>

        <label>Storage Location</label>
        <input type="text" name="storage_location"
               value="<%= request.getAttribute("location") %>" required>

        <button type="submit">Update Evidence</button>
    </form>
</div>

</body>
</html>
