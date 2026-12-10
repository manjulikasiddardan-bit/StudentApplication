<%-- 
    Document   : index
    Created on : 25 Nov, 2026, 2:24:43 PM
    Author     : trios
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Student Application</title>
       <style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    html {
        scroll-behavior: smooth;
    }

    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        min-height: 100vh;
        color: #0f172a;
        background:
            radial-gradient(circle at top right, rgba(255, 255, 255, 0.8), transparent 45%),
            linear-gradient(135deg, #ffffff 0%, #e0f2fe 55%, #bae6fd 100%);
        background-attachment: fixed;
    }

    /* Navbar */
    .navbar {
        width: 100%;
        padding: 20px 7%;
        display: flex;
        justify-content: space-between;
        align-items: center;
        background: rgba(255, 255, 255, 0.75);
        backdrop-filter: blur(10px);
        border-bottom: 1px solid rgba(14, 116, 144, 0.15);
    }

    .logo {
        color: #0f172a;
        font-size: 24px;
        font-weight: bold;
        letter-spacing: 0.5px;
    }

    .navbar ul {
        display: flex;
        list-style: none;
        gap: 30px;
    }

    .navbar ul li a {
        color: #1e293b;
        text-decoration: none;
        font-size: 16px;
        font-weight: 600;
        transition: color 0.3s ease;
    }

    .navbar ul li a:hover {
        color: #0284c7;
    }

    /* Hero Section */
    .hero {
        min-height: 85vh;
        display: flex;
        justify-content: center;
        align-items: center;
        text-align: center;
        padding: 40px 20px;
    }

    .content {
        max-width: 750px;
        color: #0f172a;
    }

    .content h1 {
        font-size: 48px;
        margin-bottom: 20px;
        color: #0c4a6e;
    }

    .content p {
        font-size: 18px;
        line-height: 1.7;
        margin-bottom: 32px;
        color: #334155;
    }

    /* Buttons */
    .buttons {
        display: flex;
        justify-content: center;
        gap: 20px;
    }

    .btn {
        display: inline-block;
        padding: 14px 30px;
        border-radius: 8px;
        text-decoration: none;
        font-size: 16px;
        font-weight: bold;
        transition: transform 0.25s ease, background-color 0.25s ease, box-shadow 0.25s ease;
    }

    .register {
        background-color: #0284c7;
        color: #ffffff;
    }

    .register:hover {
        background-color: #0369a1;
        transform: translateY(-3px);
        box-shadow: 0 8px 20px rgba(2, 132, 199, 0.28);
    }

    .login {
        background-color: #ffffff;
        color: #0284c7;
        border: 1px solid #bae6fd;
    }

    .login:hover {
        background-color: #f0f9ff;
        transform: translateY(-3px);
        box-shadow: 0 8px 20px rgba(14, 116, 144, 0.14);
    }

    /* About Section */
    .about {
        background-color: #ffffff;
        padding: 60px 20px;
        text-align: center;
        border-top: 4px solid #0284c7;
    }

    .about h2 {
        color: #0c4a6e;
        font-size: 28px;
        margin-bottom: 15px;
    }

    .about p {
        color: #475569;
        max-width: 700px;
        margin: 0 auto;
        font-size: 16px;
        line-height: 1.8;
    }

    /* Footer */
    .footer {
        text-align: center;
        color: #e0f2fe;
        padding: 20px;
        background: #0c4a6e;
        font-size: 14px;
    }

    /* Mobile Responsive */
    @media (max-width: 600px) {
        .navbar {
            flex-direction: column;
            gap: 16px;
            padding: 16px 5%;
        }

        .navbar ul {
            gap: 16px;
            flex-wrap: wrap;
            justify-content: center;
        }

        .content h1 {
            font-size: 32px;
        }

        .content p {
            font-size: 15px;
        }

        .buttons {
            flex-direction: column;
            align-items: center;
        }

        .btn {
            width: 100%;
            max-width: 260px;
        }
    }
</style>
    </head>
    <body>

        <!-- Navbar -->
        <nav class="navbar">
            <div class="logo">Student Portal</div>
            <ul>
                <li><a href="index.jsp">Home</a></li>
                <li><a href="#about">About</a></li>
                <li><a href="student_register.jsp">Register</a></li>
                <li><a href="student_login.jsp">Login</a></li>
            </ul>
        </nav>

        <!-- Hero Section -->
        <section class="hero">
            <div class="content">
                <h1>Welcome to Student Application</h1>
                <p>
                    Manage your student information easily.
                    Register your account, securely login,
                    and access your personal student dashboard
                    in one place.
                </p>
                <div class="buttons">
                    <a href="student_register.jsp" class="btn register">Student Registration</a>
                    <a href="student_login.jsp" class="btn login">Student Login</a>
                </div>
            </div>
        </section>

        <!-- About Section -->
        <section id="about" class="about">
            <h2>About Student Application</h2>
            <p>
                Student Application is a simple web application
                that allows students to register, login and
                manage their personal information through
                an individual dashboard.
            </p>
        </section>

        <!-- Footer -->
        <footer class="footer">
            <p>Student Application</p>
        </footer>

    </body>
</html>