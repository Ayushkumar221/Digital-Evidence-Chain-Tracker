
package controller;

import db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/EditCustodyServlet")
public class EditCustodyServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {

            int id = Integer.parseInt(request.getParameter("id"));

            String sql = "SELECT * FROM custody_log WHERE log_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                request.setAttribute("id", rs.getInt("log_id"));
                request.setAttribute("evidenceId", rs.getInt("evidence_id"));
                request.setAttribute("fromPerson", rs.getString("from_person"));
                request.setAttribute("toPerson", rs.getString("to_person"));
                request.setAttribute("action", rs.getString("action"));
                request.setAttribute("remarks", rs.getString("remarks"));

                request.getRequestDispatcher("editCustody.jsp")
                        .forward(request, response);
            } else {
                response.sendRedirect("CustodyServlet");
            }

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

        try (Connection con = DBConnection.getConnection()) {

            String sql = "UPDATE custody_log SET evidence_id=?, "
                    + "from_person=?, to_person=?, action=?, remarks=? "
                    + "WHERE log_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, Integer.parseInt(request.getParameter("evidence_id")));
            ps.setString(2, request.getParameter("from_person"));
            ps.setString(3, request.getParameter("to_person"));
            ps.setString(4, request.getParameter("action"));
            ps.setString(5, request.getParameter("remarks"));
            ps.setInt(6, Integer.parseInt(request.getParameter("id")));

            ps.executeUpdate();

            response.sendRedirect("CustodyServlet");

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
