
package controller;

import db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/CasesServlet")
public class CasesServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String sql = "SELECT * FROM cases ORDER BY case_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            List<Map<String, Object>> caseList = new ArrayList<>();

            while (rs.next()) {

                Map<String, Object> c = new HashMap<>();

                c.put("id", rs.getInt("case_id"));
                c.put("number", rs.getString("CASE_NUMBER"));
                c.put("title", rs.getString("CASE_TITLE"));
                c.put("description", rs.getString("DESCRIPTION"));
                c.put("status", rs.getString("STATUS"));
                c.put("createdBy", rs.getInt("CREATED_BY"));

                caseList.add(c);
            }

            request.setAttribute("caseList", caseList);

            request.getRequestDispatcher("manageCases.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            throw new ServletException("Cases Error: " + e.getMessage(), e);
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

        String caseNumber = request.getParameter("case_number");
        String caseTitle = request.getParameter("case_title");
        String description = request.getParameter("description");
        String status = request.getParameter("status");
        String createdBy = request.getParameter("created_by");

        // Server-side validation
        if (caseNumber == null || caseNumber.trim().isEmpty()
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

        String sql = "INSERT INTO cases "
                + "(CASE_NUMBER, CASE_TITLE, DESCRIPTION, STATUS, CREATED_BY) "
                + "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, caseNumber.trim());
            ps.setString(2, caseTitle.trim());
            ps.setString(3, description.trim());
            ps.setString(4, status);
            ps.setInt(5, Integer.parseInt(createdBy));

            ps.executeUpdate();

            response.sendRedirect("CasesServlet?success=1");

        } catch (Exception e) {
            throw new ServletException("Add Case Error: " + e.getMessage(), e);
        }
    }
}
