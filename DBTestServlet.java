
package controller;

import db.DBConnection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DBTestServlet")
public class DBTestServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        try (PrintWriter out = response.getWriter()) {

            Connection con = DBConnection.getConnection();

            out.println("<html><body style='font-family:Arial;text-align:center;padding:80px;'>");

            if (con != null) {
                out.println("<h1 style='color:green;'>Database Connected Successfully!</h1>");
                try {
                    con.close();
                } catch (java.sql.SQLException ex) {
                     out.println("Close Error: " + ex.getMessage());
                }
            } else {
                out.println("<h1 style='color:red;'>Database Connection Failed!</h1>");
                out.println("<p>Check database name, username and password.</p>");
            }

            out.println("</body></html>");
        }
    }
}
