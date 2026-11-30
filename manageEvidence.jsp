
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
    <title>Manage Evidence</title>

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
            width: 90%;
            margin: 30px auto;
        }

        .card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            margin-bottom: 25px;
            box-shadow: 0 3px 12px #ccc;
        }

        input, select, textarea {
            width: 100%;
            padding: 11px;
            margin: 8px 0 15px;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        button {
            background: #174b70;
            color: white;
            border: none;
            padding: 12px 22px;
            border-radius: 5px;
            cursor: pointer;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: left;
        }

        th {
            background: #173b5e;
            color: white;
        }

        .back {
            color: white;
            text-decoration: none;
        }
    </style>
</head>

<body>

<header>
    <h1>Digital Evidence Chain Tracker</h1>
    <h3>Manage Evidence</h3>
    <a class="back" href="dashboard.jsp">Back to Dashboard</a>
</header>

<div class="container">

    <div class="card">

        <h2>Add New Evidence</h2>

        <form action="EvidenceServlet" method="post">

            <label>Select Case</label>

            <select name="case_id" required>
                <option value="">Select Case</option>

                <c:forEach var="c" items="${caseList}">
                    <option value="${c.id}">
                        <c:out value="${c.number}"/>
                    </option>
                </c:forEach>

            </select>

            <label>Evidence Type</label>

            <input type="text" name="evidence_type"
                   placeholder="Example: CCTV Footage" required>

            <label>Description</label>

            <textarea name="description" maxlength="500"
                      placeholder="Enter evidence description"
                      required></textarea>

            <label>Submitted By</label>

            <select name="submitted_by" required>
                <option value="">Select User</option>

                <c:forEach var="u" items="${userList}">
                    <option value="${u.id}">
                        <c:out value="${u.name}"/>
                    </option>
                </c:forEach>

            </select>

            <label>Status</label>

            <select name="status" required>
                <option value="Submitted">Submitted</option>
                <option value="Under Review">Under Review</option>
                <option value="Verified">Verified</option>
            </select>

            <label>Storage Location</label>

            <input type="text" name="storage_location"
                   placeholder="Enter storage location" required>

            <button type="submit">Add Evidence</button>

        </form>

    </div>

    <div class="card">

        <h2>Evidence Records</h2>

        <table>

            <tr>
                <th>ID</th>
                <th>Case</th>
                <th>Evidence Type</th>
                <th>Description</th>
                <th>Submitted By</th>
                <th>Status</th>
                <th>Storage Location</th>
                <th>Action</th>
            </tr>

            <c:choose>

                <c:when test="${not empty evidenceList}">

                    <c:forEach var="e" items="${evidenceList}">

                        <tr>
                            <td><c:out value="${e.id}"/></td>
                            <td><c:out value="${e.caseNumber}"/></td>
                            <td><c:out value="${e.type}"/></td>
                            <td><c:out value="${e.description}"/></td>
                            <td><c:out value="${e.submittedBy}"/></td>
                            <td><c:out value="${e.status}"/></td>
                            <td><c:out value="${e.location}"/></td>

                            <td>
                                <a href="EditEvidenceServlet?id=${e.id}">
                                    Update
                                </a>

                                |

                                <a href="DeleteEvidenceServlet?id=${e.id}"
                                   onclick="return confirm('Are you sure you want to delete this evidence?');">
                                    Delete
                                </a>
                            </td>
                        </tr>

                    </c:forEach>

                </c:when>

                <c:otherwise>

                    <tr>
                        <td colspan="8">No Evidence Records Found</td>
                    </tr>

                </c:otherwise>

            </c:choose>

        </table>

    </div>

</div>

</body>
</html>
