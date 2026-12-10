import Connection.DbConnection;

import java.io.*;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.*;

@WebServlet("/student_register")
@MultipartConfig(
    maxFileSize = 5 * 1024 * 1024
)
public class student_register extends HttpServlet {

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("studentName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String address = request.getParameter("address");

        Part image = request.getPart("profilePicture");
        HttpSession session = request.getSession();

        // 1. Validate student details
        if (name == null || name.trim().isEmpty()
                || email == null || email.trim().isEmpty()
                || password == null || password.isEmpty()
                || address == null || address.trim().isEmpty()) {

            session.setAttribute("msg", "Please enter all details.");
            response.sendRedirect("student_register.jsp");
            return;
        }

        name = name.trim();
        email = email.trim();
        address = address.trim();

        // 2. Validate profile image
        if (image == null || image.getSize() == 0) {
            session.setAttribute("msg", "Please select a profile picture.");
            response.sendRedirect("student_register.jsp");
            return;
        }

        // 3. Database connection & queries
        DbConnection db = new DbConnection();

        String checkSql = "SELECT email FROM student_register WHERE email = ?";
        String insertSql = "INSERT INTO student_register "
                + "(name, email, password, address, image) "
                + "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = db.getConnection()) {

            if (con == null) {
                throw new SQLException("Database connection failed.");
            }

            // 4. Check duplicate email
            try (PreparedStatement checkPs = con.prepareStatement(checkSql)) {

                checkPs.setString(1, email);

                try (ResultSet rs = checkPs.executeQuery()) {

                    if (rs.next()) {
                        session.setAttribute("msg",
                                "Email already registered. Please use another email.");
                        response.sendRedirect("student_register.jsp");
                        return;
                    }
                }
            }

            // 5. Insert student details
            try (PreparedStatement ps = con.prepareStatement(insertSql);
                 InputStream inputStream = image.getInputStream()) {

                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, password);
                ps.setString(4, address);
                ps.setBlob(5, inputStream);

                // 6. Execute query
                int result = ps.executeUpdate();

                if (result > 0) {
                    session.setAttribute("msg", "Registration Successful! Please Login.");
                    response.sendRedirect("student_login.jsp");
                    return;
                } else {
                    session.setAttribute("msg", "Registration failed. Please try again.");
                    response.sendRedirect("student_register.jsp");
                    return;
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();

            if ("23000".equals(e.getSQLState())) {
                session.setAttribute("msg",
                        "Email already registered. Please use another email.");
            } else {
                session.setAttribute("msg",
                        "Database error. Unable to register student.");
            }
            response.sendRedirect("student_register.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("msg", "Registration failed. Please try again.");
            response.sendRedirect("student_register.jsp");
        }
    }
}