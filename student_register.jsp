<%-- 
    Document   : Student_Register
    Created on : 25 Nov, 2026, 2:45:51 PM
    Author     : trios
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Registration</title>

    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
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
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            color: #0f172a;
            background: linear-gradient(135deg, #ffffff 0%, #e0f2fe 60%, #bae6fd 100%);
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
            gap: 22px;
        }

        .navbar a {
            color: #1e293b;
            text-decoration: none;
            font-size: 15px;
            font-weight: 600;
            transition: color 0.2s ease;
        }

        .navbar a:hover {
            color: #0284c7;
        }

        /* Registration Card */
        .container {
            width: 450px;
            max-width: 92%;
            background: #ffffff;
            padding: 32px 30px;
            margin: 38px auto;
            border-radius: 12px;
            border: 1px solid #e0f2fe;
            box-shadow: 0 10px 25px rgba(2, 132, 199, 0.1);
            animation: fadeUp 0.45s ease both;
        }

        h2 {
            text-align: center;
            color: #0369a1;
            font-size: 25px;
            margin-bottom: 6px;
        }

        .subtitle {
            text-align: center;
            color: #64748b;
            font-size: 14px;
            margin-bottom: 22px;
        }

        label {
            display: block;
            margin-top: 15px;
            margin-bottom: 6px;
            font-size: 14px;
            font-weight: 600;
            color: #334155;
        }

        input, textarea {
            width: 100%;
            padding: 11px 12px;
            border: 1px solid #cbd5e1;
            border-radius: 7px;
            font-size: 14px;
            font-family: inherit;
            color: #0f172a;
            background-color: #f8fafc;
            transition: border-color 0.2s ease, box-shadow 0.2s ease, background-color 0.2s ease;
        }

        input[type="file"] {
            padding: 8px 10px;
            background-color: #f0f9ff;
            border-color: #bae6fd;
            cursor: pointer;
        }

        input:focus, textarea:focus {
            outline: none;
            background-color: #ffffff;
            border-color: #0284c7;
            box-shadow: 0 0 0 3px rgba(2, 132, 199, 0.14);
        }

        textarea {
            height: 82px;
            resize: vertical;
        }

        .password-wrapper {
            position: relative;
        }

        .password-wrapper input {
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
        }

        .preview-wrapper {
            display: flex;
            justify-content: center;
            margin-top: 12px;
        }

        .preview {
            display: none;
            width: 92px;
            height: 92px;
            object-fit: cover;
            border-radius: 50%;
            border: 3px solid #38bdf8;
            animation: fadeUp 0.3s ease both;
        }

        button[type="submit"] {
            width: 100%;
            padding: 13px;
            margin-top: 24px;
            border: none;
            border-radius: 7px;
            background: #0284c7;
            color: #ffffff;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.2s ease, transform 0.2s ease;
        }

        button[type="submit"]:hover {
            background: #0369a1;
            transform: translateY(-2px);
        }

        button[type="submit"]:active {
            transform: translateY(0);
        }

        .message {
            text-align: center;
            margin-bottom: 16px;
            padding: 10px 12px;
            border-radius: 7px;
            background-color: #fef2f2;
            border: 1px solid #fecaca;
            color: #dc2626;
            font-size: 14px;
            font-weight: 500;
        }

        .login-link {
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
            color: #475569;
        }

        .login-link a {
            color: #0284c7;
            font-weight: 600;
            text-decoration: none;
        }

        .login-link a:hover {
            text-decoration: underline;
        }

        @media (max-width: 500px) {
            .navbar {
                flex-direction: column;
                gap: 10px;
                padding: 14px 5%;
            }

            .container {
                padding: 24px 20px;
                margin: 22px auto;
            }
        }
    </style>
</head>

<body>

    <!-- Navbar -->
    <nav class="navbar">
        <div class="logo">Student Portal</div>
        <div class="nav-links">
            <a href="index.jsp">Home</a>
            <a href="student_login.jsp">Login</a>
        </div>
    </nav>

    <!-- Registration Form -->
    <div class="container">

        <h2>Student Registration</h2>
        <p class="subtitle">Create Your Student Account</p>

        <% if (request.getAttribute("error") != null) { %>
            <div class="message">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <%
            String msg = (String) session.getAttribute("msg");
            if (msg != null) {
        %>
            <div class="message"><%= msg %></div>
        <%
                session.removeAttribute("msg");
            }
        %>

        <form action="student_register"
              method="post"
              enctype="multipart/form-data"
              onsubmit="return validateForm()">

            <label for="studentName">Student Name</label>
            <input type="text" id="studentName" name="studentName" placeholder="Enter Student Name" required maxlength="100">

            <label for="email">Email Address</label>
            <input type="email" id="email" name="email" placeholder="Enter Email Address" required maxlength="100">

            <label for="password">Password</label>
            <div class="password-wrapper">
                <input type="password"
                       id="password"
                       name="password"
                       placeholder="Enter Password (Minimum 8 characters)"
                       required
                       minlength="8">
                <button type="button"
                        id="togglePasswordBtn"
                        class="toggle-password"
                        aria-label="Show password"
                        onclick="togglePassword()">
                    <i id="passwordIcon" class="fa-solid fa-eye"></i>
                </button>
            </div>

            <label for="address">Address</label>
            <textarea id="address"
                      name="address"
                      placeholder="Enter Your Address"
                      required></textarea>

            <label for="profilePicture">Student Profile Picture</label>
            <input type="file"
                   id="profilePicture"
                   name="profilePicture"
                   accept="image/jpeg,image/png,image/gif"
                   onchange="previewImage()"
                   required>

            <div class="preview-wrapper">
                <img id="imagePreview" class="preview" alt="Profile Preview">
            </div>

            <button type="submit">Register Now</button>

        </form>

        <div class="login-link">
            Already have an account?
            <a href="student_login.jsp">Login Here</a>
        </div>

    </div>

    <!-- JavaScript -->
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
            var name = document.getElementById("studentName").value.trim();
            var email = document.getElementById("email").value.trim();
            var password = document.getElementById("password").value;
            var address = document.getElementById("address").value.trim();
            var image = document.getElementById("profilePicture").files[0];

            if (name === "" || email === "" ||
                password === "" || address === "") {
                alert("Please fill all the fields");
                return false;
            }

            if (password.length < 8) {
                alert("Password must contain at least 8 characters");
                return false;
            }

            if (!image) {
                alert("Please select a profile picture");
                return false;
            }

            var allowedTypes = [
                "image/jpeg",
                "image/png",
                "image/gif"
            ];

            if (!allowedTypes.includes(image.type)) {
                alert("Only JPG, PNG and GIF images are allowed");
                return false;
            }

            if (image.size > 5 * 1024 * 1024) {
                alert("Image size must be below 5 MB");
                return false;
            }

            return true;
        }

        function previewImage() {
            var file = document.getElementById("profilePicture").files[0];
            var preview = document.getElementById("imagePreview");

            if (file) {
                preview.src = URL.createObjectURL(file);
                preview.style.display = "block";
            }
        }
    </script>

</body>
</html>