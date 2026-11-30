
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
    <title>Update Custody Record</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f2f4f8;
            padding: 30px;
        }

        .container {
            max-width: 550px;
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
            background: #243b64;
            color: white;
            padding: 12px 20px;
            border: none;
            cursor: pointer;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Update Custody Record</h2>

    <form action="EditCustodyServlet" method="post">

        <input type="hidden" name="id" value="<%= request.getAttribute("id") %>">

        <label>Evidence ID</label>
        <input type="number" name="evidence_id"
               value="<%= request.getAttribute("evidenceId") %>"
               min="1" required>

        <label>From Person</label>
        <input type="text" name="from_person"
               value="<%= request.getAttribute("fromPerson") %>" required>

        <label>To Person</label>
        <input type="text" name="to_person"
               value="<%= request.getAttribute("toPerson") %>" required>

        <label>Action</label>
        <select name="action" required>
            <option value="Evidence Transfer"
                <%= "Evidence Transfer".equals(request.getAttribute("action")) ? "selected" : "" %>>
                Evidence Transfer
            </option>

            <option value="Verification"
                <%= "Verification".equals(request.getAttribute("action")) ? "selected" : "" %>>
                Verification
            </option>

            <option value="Examination"
                <%= "Examination".equals(request.getAttribute("action")) ? "selected" : "" %>>
                Examination
            </option>

            <option value="Storage"
                <%= "Storage".equals(request.getAttribute("action")) ? "selected" : "" %>>
                Storage
            </option>
        </select>

        <label>Remarks</label>
        <textarea name="remarks" rows="4" required><%= request.getAttribute("remarks") %></textarea>

        <button type="submit">Update Record</button>

    </form>

    <br>
    <a href="CustodyServlet">Back to Custody Records</a>

</div>

</body>
</html>
