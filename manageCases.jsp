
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
    <title>Manage Cases</title>

    <style>
        body {
            font-family: Arial;
            background: #f2f4f7;
            padding: 25px;
        }

        .container {
            background: white;
            padding: 25px;
            border-radius: 10px;
        }

        input, textarea, select {
            padding: 10px;
            margin: 8px 0 15px;
            width: 100%;
            box-sizing: border-box;
        }

        button {
            background: #1565c0;
            color: white;
            border: none;
            padding: 12px 20px;
            cursor: pointer;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }

        th, td {
            border: 1px solid #ccc;
            padding: 10px;
            text-align: left;
        }

        th {
            background: #1565c0;
            color: white;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Manage Cases</h2>

    <h3>Add New Case</h3>

    <form action="CasesServlet" method="post">

        <label>Case Number</label>
        <input type="text" name="case_number" required>

        <label>Case Title</label>
        <input type="text" name="case_title" required>

        <label>Description</label>
        <textarea name="description" required></textarea>

        <label>Status</label>
        <select name="status" required>
            <option value="Open">Open</option>
            <option value="Under Investigation">Under Investigation</option>
            <option value="Closed">Closed</option>
        </select>

        <label>Created By (User ID)</label>
        <input type="number" name="created_by"
               value="1" min="1" required>

        <button type="submit">Add Case</button>

    </form>

    <hr>

    <h3>Case Records</h3>

    <table>

        <tr>
            <th>ID</th>
            <th>Case Number</th>
            <th>Case Title</th>
            <th>Description</th>
            <th>Status</th>
            <th>Created By</th>
            <th>Action</th>
        </tr>

        <c:choose>

            <c:when test="${not empty caseList}">

                <c:forEach var="c" items="${caseList}">

                    <tr>
                        <td><c:out value="${c.id}"/></td>
                        <td><c:out value="${c.number}"/></td>
                        <td><c:out value="${c.title}"/></td>
                        <td><c:out value="${c.description}"/></td>
                        <td><c:out value="${c.status}"/></td>
                        <td><c:out value="${c.createdBy}"/></td>

                        <td>
                            <a href="EditCaseServlet?id=${c.id}">
                                Update
                            </a>

                            |

                            <a href="DeleteCaseServlet?id=${c.id}"
                               onclick="return confirm('Are you sure you want to delete this case?');">
                                Delete
                            </a>
                        </td>
                    </tr>

                </c:forEach>

            </c:when>

            <c:otherwise>

                <tr>
                    <td colspan="7">No cases found.</td>
                </tr>

            </c:otherwise>

        </c:choose>

    </table>

    <br>

    <a href="dashboard.jsp">Back to Dashboard</a>

</div>

</body>
</html>
