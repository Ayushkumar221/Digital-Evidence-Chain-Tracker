
package controller;

import db.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/EvidenceServlet")
public class EvidenceServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Map<String, Object>> evidenceList = new ArrayList<>();
        List<Map<String, Object>> caseList = new ArrayList<>();
        List<Map<String, Object>> userList = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {

            String evidenceSQL =
                "SELECT e.*, c.CASE_NUMBER, u.name AS submitted_name " +
                "FROM evidence e " +
                "LEFT JOIN cases c ON e.CASE_ID = c.case_id " +
                "LEFT JOIN users u ON e.SUBMITTED_BY = u.user_id " +
                "ORDER BY e.evidence_id DESC";

            try (PreparedStatement ps = con.prepareStatement(evidenceSQL);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();

                    row.put("id", rs.getInt("evidence_id"));
                    row.put("caseNumber", rs.getString("CASE_NUMBER"));
                    row.put("type", rs.getString("EVIDENCE_TYPE"));
                    row.put("description", rs.getString("DESCRIPTION"));
                    row.put("submittedBy", rs.getString("submitted_name"));
                    row.put("status", rs.getString("STATUS"));
                    row.put("location", rs.getString("STORAGE_LOCATION"));

                    evidenceList.add(row);
                }
            }

            try (PreparedStatement ps = con.prepareStatement(
                    "SELECT case_id, CASE_NUMBER FROM cases");
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();

                    row.put("id", rs.getInt("case_id"));
                    row.put("number", rs.getString("CASE_NUMBER"));

                    caseList.add(row);
                }
            }

            try (PreparedStatement ps = con.prepareStatement(
                    "SELECT user_id, name FROM users");
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();

                    row.put("id", rs.getInt("user_id"));
                    row.put("name", rs.getString("name"));

                    userList.add(row);
                }
            }

            request.setAttribute("evidenceList", evidenceList);
            request.setAttribute("caseList", caseList);
            request.setAttribute("userList", userList);

            request.getRequestDispatcher("manageEvidence.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            throw new ServletException("Evidence Error: " + e.getMessage(), e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String caseId = request.getParameter("case_id");
        String type = request.getParameter("evidence_type");
        String description = request.getParameter("description");
        String submittedBy = request.getParameter("submitted_by");
        String status = request.getParameter("status");
        String location = request.getParameter("storage_location");

        // Server-side validation
        if (caseId == null || !caseId.matches("[0-9]+")
                || submittedBy == null || !submittedBy.matches("[0-9]+")
                || type == null || type.trim().isEmpty()
                || description == null || description.trim().isEmpty()
                || description.length() > 500
                || status == null
                || location == null || location.trim().isEmpty()
                || !Arrays.asList("Submitted", "Under Review", "Verified").contains(status)) {

            response.sendError(400,
                    "Invalid input! Please enter all fields correctly.");
            return;
        }

        String sql = "INSERT INTO evidence "
                + "(CASE_ID, EVIDENCE_TYPE, DESCRIPTION, SUBMITTED_BY, STATUS, STORAGE_LOCATION) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, Integer.parseInt(caseId));
            ps.setString(2, type.trim());
            ps.setString(3, description.trim());
            ps.setInt(4, Integer.parseInt(submittedBy));
            ps.setString(5, status);
            ps.setString(6, location.trim());

            ps.executeUpdate();

            response.sendRedirect("EvidenceServlet?success=1");

        } catch (Exception e) {
            throw new ServletException("Add Evidence Error: " + e.getMessage(), e);
        }
    }
}
