
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%
    if (session.getAttribute("adminUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Custody Records</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f2f4f8;
            margin: 0;
            padding: 25px;
        }

        .container {
            max-width: 1100px;
            margin: auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
        }

        h2 { color: #243b64; }

        input, textarea, select {
            width: 100%;
            padding: 10px;
            margin: 8px 0 15px;
            box-sizing: border-box;
        }

        button {
            background: #243b64;
            color: white;
            padding: 11px 20px;
            border: none;
            cursor: pointer;
            border-radius: 5px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: left;
        }

        th {
            background: #243b64;
            color: white;
        }

        tr:nth-child(even) {
            background: #f2f4f8;
        }

        a { color: #243b64; }
    </style>
</head>

<body>

<div class="container">

    <h2>Manage Custody Records</h2>

    <p>Record evidence transfer and custody details.</p>

    <h3>Add New Custody Record</h3>

    <form action="CustodyServlet" method="post">

        <label>Evidence ID</label>
        <input type="number" name="evidence_id"
               min="1" max="999999" required>

        <label>From Person</label>
        <input type="text" name="from_person"
               pattern="[A-Za-z ]{2,100}"
               title="Enter at least 2 letters" required>

        <label>To Person</label>
        <input type="text" name="to_person"
               pattern="[A-Za-z ]{2,100}"
               title="Enter at least 2 letters" required>

        <label>Action</label>
        <select name="action" required>
            <option value="">Select Action</option>
            <option value="Evidence Transfer">Evidence Transfer</option>
            <option value="Verification">Verification</option>
            <option value="Examination">Examination</option>
            <option value="Storage">Storage</option>
        </select>

        <label>Remarks</label>
        <textarea name="remarks" rows="3"
                  maxlength="500" required></textarea>

        <button type="submit">Add Custody Record</button>

    </form>

    <hr>

    <h3>Custody Records</h3>

    <table>
        <tr>
            <th>ID</th>
            <th>Evidence ID</th>
            <th>From Person</th>
            <th>To Person</th>
            <th>Action</th>
            <th>Remarks</th>
            <th>Transfer Date</th>
            <th>Action</th>
        </tr>

        <c:choose>
            <c:when test="${not empty custodyList}">

                <c:forEach var="c" items="${custodyList}">
                    <tr>
                        <td>${c.id}</td>
                        <td>${c.evidenceId}</td>
                        <td>${c.fromPerson}</td>
                        <td>${c.toPerson}</td>
                        <td>${c.action}</td>
                        <td>${c.remarks}</td>
                        <td>${c.transferDate}</td>
                        <td>
                            <a href="EditCustodyServlet?id=${c.id}">Update</a>
                            |
                            <a href="DeleteCustodyServlet?id=${c.id}"
                               onclick="return confirm('Are you sure?');">
                                Delete
                            </a>
                        </td>
                    </tr>
                </c:forEach>

            </c:when>

            <c:otherwise>
                <tr>
                    <td colspan="8">No custody records found.</td>
                </tr>
            </c:otherwise>
        </c:choose>

    </table>

    <br>

    <a href="dashboard.jsp">Back to Dashboard</a>

</div>

</body>
</html>
