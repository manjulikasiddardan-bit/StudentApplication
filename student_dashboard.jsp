<%-- 
    Document   : student_dashboard
    Created on : 25 Nov, 2026, 5:53:09 PM
    Author     : trios
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="Connection.DbConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Student Dashboard</title>

        <!-- Font Awesome -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }

            @keyframes fadeUp {
                from {
                    opacity: 0;
                    transform: translateY(14px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            body {
                min-height: 100vh;
                color: #0f172a;
                background:
                    radial-gradient(circle at top right, rgba(255, 255, 255, 0.85), transparent 45%),
                    linear-gradient(135deg, #ffffff 0%, #e0f2fe 55%, #bae6fd 100%);
                background-attachment: fixed;
            }

            /* Navbar */
            .navbar {
                width: 100%;
                padding: 16px 7%;
                display: flex;
                justify-content: space-between;
                align-items: center;
                background: rgba(255, 255, 255, 0.85);
                backdrop-filter: blur(8px);
                border-bottom: 1px solid #bae6fd;
            }

            .logo {
                color: #0369a1;
                font-size: 22px;
                font-weight: bold;
            }

            .nav-links {
                display: flex;
                align-items: center;
                gap: 20px;
            }

            .logout-btn {
                display: inline-flex;
                align-items: center;
                gap: 8px;
                padding: 9px 16px;
                background: #0284c7;
                color: #ffffff;
                text-decoration: none;
                font-size: 14px;
                font-weight: 600;
                border-radius: 8px;
                transition: background-color 0.2s ease, transform 0.2s ease, box-shadow 0.2s ease;
            }

            .logout-btn:hover {
                background: #0369a1;
                transform: translateY(-1px);
                box-shadow: 0 6px 14px rgba(2, 132, 199, 0.22);
            }

            /* Dashboard Container */
            .dashboard-wrapper {
                max-width: 720px;
                margin: 44px auto;
                padding: 0 20px;
                animation: fadeUp 0.45s ease both;
            }

            .dashboard-header {
                margin-bottom: 22px;
            }

            .dashboard-header h1 {
                color: #0c4a6e;
                font-size: 28px;
                margin-bottom: 4px;
            }

            .dashboard-header p {
                color: #64748b;
                font-size: 14px;
            }

            .profile-card {
                background: #ffffff;
                border: 1px solid #e0f2fe;
                border-radius: 14px;
                padding: 32px;
                box-shadow: 0 12px 30px rgba(12, 74, 110, 0.1);
                display: flex;
                align-items: center;
                gap: 28px;
            }

            .avatar-box {
                flex-shrink: 0;
            }

            .profile-img {
                width: 124px;
                height: 124px;
                object-fit: cover;
                border-radius: 50%;
                border: 3px solid #38bdf8;
                box-shadow: 0 6px 16px rgba(2, 132, 199, 0.2);
                display: block;
            }

            .profile-details h2 {
                color: #0369a1;
                font-size: 24px;
                margin-bottom: 10px;
            }

            .info-row {
                display: flex;
                align-items: center;
                gap: 10px;
                color: #334155;
                font-size: 15px;
                margin-bottom: 8px;
            }

            .info-row i {
                color: #0284c7;
                width: 18px;
                text-align: center;
            }

            .error-box {
                background: #fef2f2;
                border: 1px solid #fecaca;
                color: #dc2626;
                padding: 14px 18px;
                border-radius: 10px;
                font-size: 14px;
                font-weight: 500;
            }

            @media (max-width: 600px) {
                .navbar {
                    flex-direction: column;
                    gap: 12px;
                    padding: 14px 5%;
                }

                .profile-card {
                    flex-direction: column;
                    text-align: center;
                    padding: 24px 20px;
                }

                .info-row {
                    justify-content: center;
                }
            }
        </style>
    </head>
    <body>

        <%
            String msg = (String) session.getAttribute("msg");
            if (msg != null) {
        %>
        <script>alert("<%= msg.replace("\"", "\\\"") %>");</script>
        <%
                session.removeAttribute("msg");
            }
        %>

        <nav class="navbar">
            <div class="logo">Student Portal</div>
            <div class="nav-links">
                <a href="index.jsp" class="logout-btn">
                    <i class="fa-solid fa-right-from-bracket"></i>
                    Logout
                </a>
            </div>
        </nav>

        <div class="dashboard-wrapper">
            <div class="dashboard-header">
                <h1>Student Dashboard</h1>
                <p>Overview of your registered student profile</p>
            </div>

            <%
                Integer id = (Integer) session.getAttribute("id");
                String email = (String) session.getAttribute("email");

                if (id != null && email != null) {
                    try {
                        DbConnection db = new DbConnection();
                        ResultSet userResult = db.Select("SELECT * FROM student_register WHERE id='" + id + "' AND email='" + email + "'");
                        if (userResult != null && userResult.next()) {
            %>
            <div class="profile-card">
<!--                <div class="avatar-box">
                    <img src="image_getting.jsp?name=<%= userResult.getInt("id") %>"
                         alt="Student Profile Picture"
                         class="profile-img">
                </div>-->
                <div class="profile-details">
                    <h2>Hello, <%= userResult.getString("name") %>!</h2>
                    <div class="info-row">
                        <i class="fa-solid fa-id-badge"></i>
                        <span>Student ID: <strong><%= userResult.getInt("id") %></strong></span>
                    </div>
                    <div class="info-row">
                        <i class="fa-solid fa-envelope"></i>
                        <span><%= userResult.getString("email") %></span>
                    </div>
                    <% if (userResult.getString("address") != null && !userResult.getString("address").trim().isEmpty()) { %>
                    <div class="info-row">
                        <i class="fa-solid fa-location-dot"></i>
                        <span><%= userResult.getString("address") %></span>
                    </div>
                    <% } %>
                </div>
            </div>
            <%
                        } else {
            %>
            <div class="error-box">
                Student profile not found. Please log in again.
            </div>
            <%
                        }
                    } catch (Exception e) {
            %>
            <div class="error-box">
                Error: <%= e.getMessage() %>
            </div>
            <%
                    }
                } else {
                    session.setAttribute("msg", "Session Out Please Login");
                    response.sendRedirect("student_login.jsp");
                }
            %>
        </div>

    </body>
</html>