<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Staff Login - Ocean View Resort</title>
    
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            min-height: 100vh;
            background: linear-gradient(rgba(0,0,0,0.45), rgba(0,0,0,0.55)),
                        url('https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=2073&auto=format&fit=crop') center/cover no-repeat fixed;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .login-container {
            background: rgba(255, 255, 255, 0.96);
            backdrop-filter: blur(8px);
            border-radius: 16px;
            padding: 40px 32px;
            width: 100%;
            max-width: 420px;
            box-shadow: 0 12px 40px rgba(0, 0, 0, 0.28);
            text-align: center;
            border: 1px solid rgba(255,255,255,0.3);
        }

        .logo {
            margin-bottom: 28px;
        }

        .logo img {
            width: 180px;
            height: auto;
        }

        h1 {
            color: #0284c7;
            font-size: 1.85rem;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .subtitle {
            color: #555;
            font-size: 1.05rem;
            margin-bottom: 32px;
        }

        .error-message {
            margin-bottom: 16px;
            padding: 10px 12px;
            border-radius: 6px;
            background: #fee2e2;
            color: #b91c1c;
            font-size: 0.9rem;
        }

        .form-group {
            margin-bottom: 24px;
            text-align: left;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #2c3e50;
            font-weight: 500;
            font-size: 0.95rem;
        }

        input {
            width: 100%;
            padding: 14px 16px 14px 44px;
            border: 1px solid #d1d9e0;
            border-radius: 8px;
            font-size: 1rem;
            transition: all 0.25s ease;
            background: #f9fcff;
            color: #111827;
        }

        input:focus {
            outline: none;
            border-color: #0284c7;
            box-shadow: 0 0 0 4px rgba(2, 132, 199, 0.15);
            background: white;
        }

        .input-wrapper {
            position: relative;
        }

        .input-wrapper::before {
            content: '';
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            font-size: 1.3rem;
            color: #64748b;
        }

        .input-wrapper.username::before {
            content: '👤';
        }

        .input-wrapper.password::before {
            content: '🔒';
        }

        .btn-login {
            width: 100%;
            padding: 14px;
            background: #0284c7;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1.05rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 12px;
        }

        .btn-login:hover {
            background: #0369a1;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(2, 132, 199, 0.3);
        }

        .forgot-password {
            display: block;
            margin: 20px 0 28px;
            color: #3b82f6;
            text-decoration: none;
            font-size: 0.92rem;
            transition: color 0.2s;
        }

        .forgot-password:hover {
            color: #2563eb;
            text-decoration: underline;
        }

        .footer {
            margin-top: 32px;
            color: #64748b;
            font-size: 0.85rem;
        }

        @media (max-width: 480px) {
            .login-container {
                padding: 32px 24px;
            }
            h1 {
                font-size: 1.65rem;
            }
        }
    </style>
</head>
<body>

    <div class="login-container">
        <div class="logo">
            <!-- You can replace this with your actual logo -->
            <img src="https://via.placeholder.com/180x60/0284c7/ffffff?text=Ocean+View+Resort" alt="Ocean View Resort">
        </div>

        <h1>Staff Login</h1>
        <div class="subtitle">Ocean View Resort</div>

        <% if (errorMessage != null) { %>
            <div class="error-message"><%= errorMessage %></div>
        <% } %>

        <form action="<%= request.getContextPath() %>/login" method="post">
            <div class="form-group">
                <label for="username">Username</label>
                <div class="input-wrapper username">
                    <input type="text" id="username" name="username" placeholder="Enter your username" required autofocus>
                </div>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <div class="input-wrapper password">
                    <input type="password" id="password" name="password" placeholder="••••••••" required>
                </div>
            </div>

            <button type="submit" class="btn-login">Login</button>
        </form>

        <a href="forgot-password.jsp" class="forgot-password">Forgot Password?</a>

        <div class="footer">
            © 2024 Ocean View Resort. All rights reserved.
        </div>
    </div>

</body>
</html>
