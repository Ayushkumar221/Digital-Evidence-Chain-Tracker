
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

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("username");
        String password = request.getParameter("password");

        // Server-side validation
        if (email == null || email.trim().isEmpty()
                || !email.trim().matches(
                "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$"
                )
                || password == null || password.trim().isEmpty()
                || password.length() > 100) {

            response.sendRedirect("login.jsp?error=invalid");
            return;
        }

        String sql = "SELECT * FROM users WHERE email=? AND password=? AND role=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email.trim());
            ps.setString(2, password);
            ps.setString(3, "Administrator");

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    HttpSession oldSession = request.getSession(false);

                    if (oldSession != null) {
                        oldSession.invalidate();
                    }

                    HttpSession session = request.getSession(true);
                    session.setAttribute("adminUser", rs.getString("name"));

                    response.sendRedirect("dashboard.jsp");

                } else {
                    response.sendRedirect("login.jsp?error=1");
                }
            }

        } catch (Exception e) {
            throw new ServletException("Login Error: " + e.getMessage(), e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("login.jsp");
    }
}
