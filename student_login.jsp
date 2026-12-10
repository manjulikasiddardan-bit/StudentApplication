<%-- 
    Document   : student_login
    Created on : 25 Nov, 2026, 3:02:26 PM
    Author     : trios
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Student Login</title>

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
                display: flex;
                justify-content: center;
                align-items: center;
                padding: 20px;
            }

            .login-container {
                width: 400px;
                max-width: 100%;
                background: #ffffff;
                color: #0f172a;
                padding: 36px 32px;
                border-radius: 14px;
                border: 1px solid #e0f2fe;
                box-shadow: 0 12px 30px rgba(12, 74, 110, 0.12);
                animation: fadeUp 0.45s ease both;
            }

            h2 {
                text-align: center;
                color: #0c4a6e;
                font-size: 26px;
                margin-bottom: 6px;
            }

            .subtitle {
                text-align: center;
                color: #64748b;
                font-size: 14px;
                margin-bottom: 24px;
            }

            label {
                display: block;
                margin-bottom: 7px;
                font-size: 14px;
                font-weight: 600;
                color: #1e293b;
            }

            input {
                width: 100%;
                padding: 12px 13px;
                margin-bottom: 18px;
                border: 1px solid #cbd5e1;
                border-radius: 8px;
                font-size: 14px;
                color: #0f172a;
                background-color: #f8fafc;
                transition: border-color 0.2s ease, box-shadow 0.2s ease, background-color 0.2s ease;
            }

            input:focus {
                outline: none;
                background-color: #ffffff;
                border-color: #0284c7;
                box-shadow: 0 0 0 3px rgba(2, 132, 199, 0.15);
            }

            .password-wrapper {
                position: relative;
                margin-bottom: 18px;
            }

            .password-wrapper input {
                margin-bottom: 0;
                padding-right: 44px;
            }

            .toggle-password {
                position: absolute;
                right: 10px;
                top: 50%;
                transform: translateY(-50%);
                background: none;
                border: none;
                color: #64748b;
                font-size: 16px;
                cursor: pointer;
                padding: 6px;
                width: auto;
                margin-top: 0;
                box-shadow: none;
                display: flex;
                align-items: center;
                justify-content: center;
                transition: color 0.2s ease;
            }

            .toggle-password:hover {
                background: none;
                color: #0284c7;
                transform: translateY(-50%);
                box-shadow: none;
            }

            button[type="submit"] {
                width: 100%;
                padding: 13px;
                margin-top: 6px;
                background: #0284c7;
                color: #ffffff;
                border: none;
                border-radius: 8px;
                cursor: pointer;
                font-size: 16px;
                font-weight: bold;
                transition: background-color 0.2s ease, transform 0.2s ease, box-shadow 0.2s ease;
            }

            button[type="submit"]:hover {
                background: #0369a1;
                transform: translateY(-2px);
                box-shadow: 0 8px 18px rgba(2, 132, 199, 0.24);
            }

            button[type="submit"]:active {
                transform: translateY(0);
            }

            .message {
                text-align: center;
                margin-bottom: 16px;
                padding: 10px 12px;
                border-radius: 8px;
                font-size: 14px;
                font-weight: 500;
            }

            .error {
                background-color: #fef2f2;
                border: 1px solid #fecaca;
                color: #dc2626;
            }

            .success {
                background-color: #f0fdf4;
                border: 1px solid #bbf7d0;
                color: #16a34a;
            }

            .register-link {
                text-align: center;
                margin-top: 22px;
                font-size: 14px;
                color: #475569;
            }

            .register-link a {
                color: #0284c7;
                font-weight: 600;
                text-decoration: none;
            }

            .register-link a:hover {
                text-decoration: underline;
            }
        </style>
    </head>
    <body>
  <%
            String msg = (String) session.getAttribute("msg");
            if (msg != null) {
        %>
        <script> alert("<%=msg%>");</script>
        <%
            }
            session.removeAttribute("msg");
        %>

        <div class="login-container">

            <h2>Student Login</h2>

            <p class="subtitle">Welcome Back!</p>

            <% if (request.getAttribute("error") != null) { %>
                <p class="message error">
                    <%= request.getAttribute("error") %>
                </p>
            <% } %>

            <form action="student_login" method="post" onsubmit="return validateForm()">

                <label for="email">Email Address</label>
                <input type="email" id="email" name="email" placeholder="Enter your email">

                <label for="password">Password</label>
                <div class="password-wrapper">
                    <input type="password" id="password" name="password" placeholder="Enter your password">
                    <button type="button"
                            id="togglePasswordBtn"
                            class="toggle-password"
                            aria-label="Show password"
                            onclick="togglePassword()">
                        <i id="passwordIcon" class="fa-solid fa-eye"></i>
                    </button>
                </div>

                <button type="submit">Login</button>

            </form>

            <div class="register-link">
                Don't have an account?
                <a href="student_register.jsp">Register</a>
            </div>

        </div>

        <script>
            function togglePassword() {
                var passwordInput = document.getElementById("password");
                var toggleBtn = document.getElementById("togglePasswordBtn");
                var passwordIcon = document.getElementById("passwordIcon");

                if (passwordInput.type === "password") {
                    passwordInput.type = "text";
                    passwordIcon.classList.remove("fa-eye");
                    passwordIcon.classList.add("fa-eye-slash");
                    toggleBtn.setAttribute("aria-label", "Hide password");
                } else {
                    passwordInput.type = "password";
                    passwordIcon.classList.remove("fa-eye-slash");
                    passwordIcon.classList.add("fa-eye");
                    toggleBtn.setAttribute("aria-label", "Show password");
                }
            }

            function validateForm() {
                var email = document.getElementById("email").value.trim();
                var password = document.getElementById("password").value;

                if (email === "" || password === "") {
                    alert("Please enter email and password");
                    return false;
                }

                return true;
            }
        </script>

    </body>
</html>