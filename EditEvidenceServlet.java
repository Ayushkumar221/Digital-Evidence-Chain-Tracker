
package controller;

import db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Arrays;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/EditEvidenceServlet")
public class EditEvidenceServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String idValue = request.getParameter("id");

        if (idValue == null || !idValue.matches("[0-9]+")) {
            response.sendError(400, "Invalid Evidence ID");
            return;
        }

        int id = Integer.parseInt(idValue);

        String sql = "SELECT * FROM evidence WHERE evidence_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    request.setAttribute("id", rs.getInt("evidence_id"));
                    request.setAttribute("caseId", rs.getInt("CASE_ID"));
                    request.setAttribute("evidenceType", rs.getString("EVIDENCE_TYPE"));
                    request.setAttribute("description", rs.getString("DESCRIPTION"));
                    request.setAttribute("submittedBy", rs.getInt("SUBMITTED_BY"));
                    request.setAttribute("status", rs.getString("STATUS"));
                    request.setAttribute("location", rs.getString("STORAGE_LOCATION"));

                    request.getRequestDispatcher("editEvidence.jsp")
                           .forward(request, response);
                } else {
                    response.sendRedirect("EvidenceServlet");
                }
            }

        } catch (Exception e) {
            throw new ServletException("Edit Error: " + e.getMessage(), e);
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

        String idValue = request.getParameter("id");
        String caseValue = request.getParameter("case_id");
        String type = request.getParameter("evidence_type");
        String description = request.getParameter("description");
        String submittedValue = request.getParameter("submitted_by");
        String status = request.getParameter("status");
        String location = request.getParameter("storage_location");

        List<String> validStatus = Arrays.asList(
                "Submitted", "Under Review", "Verified"
        );

        if (idValue == null || !idValue.matches("[0-9]+")
                || caseValue == null || !caseValue.matches("[0-9]+")
                || submittedValue == null || !submittedValue.matches("[0-9]+")
                || type == null || type.trim().isEmpty()
                || description == null || description.trim().isEmpty()
                || description.length() > 500
                || status == null || !validStatus.contains(status)
                || location == null || location.trim().isEmpty()) {

            response.sendError(400,
                    "Invalid input! Please enter all fields correctly.");
            return;
        }

        int id = Integer.parseInt(idValue);
        int caseId = Integer.parseInt(caseValue);
        int submittedBy = Integer.parseInt(submittedValue);

        String sql = "UPDATE evidence SET CASE_ID=?, EVIDENCE_TYPE=?, "
                + "DESCRIPTION=?, SUBMITTED_BY=?, STATUS=?, "
                + "STORAGE_LOCATION=? WHERE evidence_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, caseId);
            ps.setString(2, type.trim());
            ps.setString(3, description.trim());
            ps.setInt(4, submittedBy);
            ps.setString(5, status);
            ps.setString(6, location.trim());
            ps.setInt(7, id);

            ps.executeUpdate();

            response.sendRedirect("EvidenceServlet?updated=1");

        } catch (Exception e) {
            throw new ServletException("Update Error: " + e.getMessage(), e);
        }
    }
}
