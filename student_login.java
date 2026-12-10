/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

/**
 *
 * @author trios
 */
import Connection.DbConnection;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/student_login")
public class student_login extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");
        HttpSession session = request.getSession();

        // 1. Check empty values
        if (email == null || email.trim().isEmpty()
                || password == null || password.isEmpty()) {

            request.setAttribute("error", "Please enter email and password.");
            request.getRequestDispatcher("student_login.jsp").forward(request, response);
            return;
        }

        email = email.trim();

        // 2. SQL SELECT query
        String sql = "SELECT id, name, email, password "
                   + "FROM student_register WHERE email = ?";

        DbConnection db = new DbConnection();

        try (Connection con = db.getConnection()) {

            if (con == null) {
                throw new SQLException("Database connection failed.");
            }

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, email);

                try (ResultSet rs = ps.executeQuery()) {

                    // 3. Check if email exists
                    if (rs.next()) {

                        String dbPassword = rs.getString("password");

                        // 4. Check password
                        if (password.equals(dbPassword)) {

                            // 5. Store student info in session
                            session.setAttribute("id", rs.getInt("id"));
                            session.setAttribute("name", rs.getString("name"));
                            session.setAttribute("email", rs.getString("email"));
                            session.setAttribute("msg", "Successfully Login!");

                            response.sendRedirect("student_dashboard.jsp");
                            return;

                        } else {
                            session.setAttribute("msg", "Incorrect password!");
                            response.sendRedirect("student_login.jsp");
                            return;
                        }

                    } else {
                        session.setAttribute("msg", "Email not registered!");
                        response.sendRedirect("student_login.jsp");
                        return;
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("msg", "Something went wrong. Please try again.");
            response.sendRedirect("student_login.jsp");
        }
    }
}