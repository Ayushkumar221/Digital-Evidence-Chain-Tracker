
package controller;

import db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Arrays;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/EditCaseServlet")
public class EditCasesServlet extends HttpServlet {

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
            response.sendError(400, "Invalid Case ID");
            return;
        }

        try {
            int id = Integer.parseInt(idValue);

            String sql = "SELECT * FROM cases WHERE case_id=?";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setInt(1, id);

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {

                        request.setAttribute("id", rs.getInt("case_id"));
                        request.setAttribute("number", rs.getString("CASE_NUMBER"));
                        request.setAttribute("title", rs.getString("CASE_TITLE"));
                        request.setAttribute("description", rs.getString("DESCRIPTION"));
                        request.setAttribute("status", rs.getString("STATUS"));
                        request.setAttribute("createdBy", rs.getInt("CREATED_BY"));

                        request.getRequestDispatcher("editCase.jsp")
                                .forward(request, response);

                    } else {
                        response.sendRedirect("CasesServlet");
                    }
                }
            }

        } catch (Exception e) {
            throw new ServletException("Edit Case Error: " + e.getMessage(), e);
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
        String caseNumber = request.getParameter("case_number");
        String caseTitle = request.getParameter("case_title");
        String description = request.getParameter("description");
        String status = request.getParameter("status");
        String createdBy = request.getParameter("created_by");

        // Server-side validation
        if (idValue == null || !idValue.matches("[0-9]+")
                || caseNumber == null || caseNumber.trim().isEmpty()
                || caseNumber.length() > 50
                || caseTitle == null || caseTitle.trim().isEmpty()
                || caseTitle.length() > 150
                || description == null || description.trim().isEmpty()
                || description.length() > 500
                || createdBy == null || !createdBy.matches("[0-9]+")
                || status == null
                || !Arrays.asList("Open", "Under Investigation", "Closed")
                        .contains(status)) {

            response.sendError(400,
                    "Invalid input! Please enter all case details correctly.");
            return;
        }

        try {
            int id = Integer.parseInt(idValue);

            String sql = "UPDATE cases SET CASE_NUMBER=?, CASE_TITLE=?, "
                    + "DESCRIPTION=?, STATUS=?, CREATED_BY=? WHERE case_id=?";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, caseNumber.trim());
                ps.setString(2, caseTitle.trim());
                ps.setString(3, description.trim());
                ps.setString(4, status);
                ps.setInt(5, Integer.parseInt(createdBy));
                ps.setInt(6, id);

                ps.executeUpdate();
            }

            response.sendRedirect("CasesServlet?updated=1");

        } catch (Exception e) {
            throw new ServletException("Update Case Error: " + e.getMessage(), e);
        }
    }
}
