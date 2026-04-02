<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String error = request.getParameter("error");
    String message = request.getParameter("message");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Secret Journal - Login</title>
    <style>
        :root {
            --ink: #172033;
            --card: rgba(255, 255, 255, 0.92);
            --line: rgba(23, 32, 51, 0.12);
            --accent: #0f4c81;
        }
        body {
            font-family: Georgia, "Times New Roman", serif;
            background:
                radial-gradient(circle at top left, rgba(15, 76, 129, 0.22), transparent 28%),
                radial-gradient(circle at bottom right, rgba(34, 84, 61, 0.16), transparent 30%),
                linear-gradient(135deg, #eef4ff, #f8fafc 42%, #edf7f7);
            margin: 0;
            color: var(--ink);
            min-height: 100vh;
        }
        .shell {
            max-width: 1100px;
            margin: 0 auto;
            padding: 48px 24px;
        }
        .layout {
            display: grid;
            grid-template-columns: 0.9fr 1.1fr;
            gap: 28px;
        }
        .info {
            padding: 32px 8px 32px 0;
        }
        .eyebrow {
            text-transform: uppercase;
            letter-spacing: 0.18em;
            font-size: 12px;
            color: #4b5563;
        }
        .info h1 {
            font-size: clamp(40px, 5vw, 62px);
            line-height: 0.95;
            margin: 14px 0 16px;
        }
        .info p,
        .meta {
            font-family: "Trebuchet MS", Arial, sans-serif;
            line-height: 1.75;
            color: #334155;
        }
        .card {
            background: var(--card);
            padding: 32px;
            border-radius: 28px;
            border: 1px solid var(--line);
            box-shadow: 0 24px 60px rgba(15, 23, 42, 0.12);
            backdrop-filter: blur(12px);
        }
        input {
            width: 100%;
            padding: 14px;
            margin-top: 8px;
            margin-bottom: 18px;
            box-sizing: border-box;
            border-radius: 14px;
            border: 1px solid rgba(23, 32, 51, 0.14);
            background: rgba(255, 255, 255, 0.84);
        }
        button {
            width: 100%;
            padding: 14px;
            border: 0;
            border-radius: 999px;
            background: var(--accent);
            color: #ffffff;
            font-weight: bold;
            cursor: pointer;
            font-family: "Trebuchet MS", Arial, sans-serif;
        }
        .note {
            margin-bottom: 16px;
            padding: 12px 14px;
            border-radius: 14px;
            font-family: "Trebuchet MS", Arial, sans-serif;
        }
        .error {
            background: #fee2e2;
            color: #991b1b;
        }
        .success {
            background: #dcfce7;
            color: #166534;
        }
        a {
            color: var(--accent);
            font-family: "Trebuchet MS", Arial, sans-serif;
        }
        .meta {
            display: grid;
            gap: 12px;
            margin-top: 24px;
        }
        @media (max-width: 860px) {
            .layout {
                grid-template-columns: 1fr;
            }
            .info {
                padding-right: 0;
            }
        }
    </style>
</head>
<body>
    <div class="shell">
        <div class="layout">
            <section class="info">
                <div class="eyebrow">Welcome Back</div>
                <h1>Open your private dashboard.</h1>
                <p>Sign in with the account you created and continue into the journal area. The app now handles setup problems more gracefully for local demos.</p>
                <div class="meta">
                    <div>Session-based dashboard access</div>
                    <div>Cleaner user feedback</div>
                    <div>Responsive layout for desktop and mobile</div>
                </div>
            </section>
            <section class="card">
                <h2>Login</h2>

                <% if (error != null && !error.isEmpty()) { %>
                    <div class="note error"><%= error %></div>
                <% } %>

                <% if (message != null && !message.isEmpty()) { %>
                    <div class="note success"><%= message %></div>
                <% } %>

                <form action="login" method="post">
                    <label>Username</label>
                    <input type="text" name="username" required>

                    <label>Password</label>
                    <input type="password" name="password" required>

                    <button type="submit">Login</button>
                </form>

                <p><a href="register.jsp">Create a new account</a></p>
                <p><a href="index.jsp">Back to home</a></p>
            </section>
        </div>
    </div>
</body>
</html>
