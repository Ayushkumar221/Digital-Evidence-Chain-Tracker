
package controller;

import db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/CustodyServlet")
public class CustodyServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Map<String, Object>> custodyList = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {

            String sql = "SELECT * FROM custody_log ORDER BY log_id DESC";

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, Object> record = new HashMap<>();

                record.put("id", rs.getInt("log_id"));
                record.put("evidenceId", rs.getInt("evidence_id"));
                record.put("fromPerson", rs.getString("from_person"));
                record.put("toPerson", rs.getString("to_person"));
                record.put("action", rs.getString("action"));
                record.put("remarks", rs.getString("remarks"));
                record.put("transferDate", rs.getTimestamp("transfer_date"));

                custodyList.add(record);
            }

            request.setAttribute("custodyList", custodyList);

            request.getRequestDispatcher("manageCustody.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            throw new ServletException(e);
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
        String evidenceValue = request.getParameter("evidence_id");
        String fromPerson = request.getParameter("from_person");
        String toPerson = request.getParameter("to_person");
        String action = request.getParameter("action");
        String remarks = request.getParameter("remarks");

        if (evidenceValue == null || !evidenceValue.matches("[0-9]+")
                || fromPerson == null || fromPerson.trim().isEmpty()
                || toPerson == null || toPerson.trim().isEmpty()
                || action == null || action.trim().isEmpty()
                || remarks == null || remarks.trim().isEmpty()) {

            response.sendError(400, "Invalid input! Please fill all fields correctly.");
            return;
        }

        int evidenceId = Integer.parseInt(evidenceValue);

        try (Connection con = DBConnection.getConnection()) {

            String sql = "INSERT INTO custody_log "
                    + "(evidence_id, from_person, to_person, action, remarks) "
                    + "VALUES (?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, evidenceId);
            ps.setString(2, request.getParameter("from_person"));
            ps.setString(3, request.getParameter("to_person"));
            ps.setString(4, request.getParameter("action"));
            ps.setString(5, request.getParameter("remarks"));

            ps.executeUpdate();

            response.sendRedirect("CustodyServlet");

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
