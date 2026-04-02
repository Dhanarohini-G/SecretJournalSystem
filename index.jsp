<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Secret Journal System</title>
    <style>
        :root {
            --ink: #172033;
            --paper: #f7f5ef;
            --accent: #ba4a32;
            --muted: #6b7280;
            --card: rgba(255, 255, 255, 0.86);
            --line: rgba(23, 32, 51, 0.12);
        }
        body {
            font-family: Georgia, "Times New Roman", serif;
            background:
                radial-gradient(circle at top left, rgba(186, 74, 50, 0.18), transparent 32%),
                radial-gradient(circle at bottom right, rgba(34, 84, 61, 0.16), transparent 28%),
                linear-gradient(135deg, #f6ead6, #f7f5ef 45%, #edf1ea);
            margin: 0;
            color: var(--ink);
            min-height: 100vh;
        }
        .shell {
            max-width: 1100px;
            margin: 0 auto;
            padding: 48px 24px 64px;
        }
        .hero {
            display: grid;
            grid-template-columns: 1.2fr 0.8fr;
            gap: 28px;
        }
        .panel {
            background: var(--card);
            border: 1px solid var(--line);
            border-radius: 28px;
            padding: 36px;
            backdrop-filter: blur(12px);
            box-shadow: 0 24px 60px rgba(23, 32, 51, 0.12);
        }
        .eyebrow {
            text-transform: uppercase;
            letter-spacing: 0.18em;
            font-size: 12px;
            color: var(--muted);
        }
        h1 {
            font-size: clamp(42px, 6vw, 74px);
            line-height: 0.95;
            margin: 12px 0 18px;
        }
        .lead,
        .feature {
            font-family: "Trebuchet MS", Arial, sans-serif;
            font-size: 18px;
            line-height: 1.7;
            color: #334155;
        }
        .actions a {
            display: inline-block;
            margin: 18px 12px 0 0;
            padding: 14px 22px;
            border-radius: 999px;
            text-decoration: none;
            font-weight: bold;
            font-family: "Trebuchet MS", Arial, sans-serif;
        }
        .primary {
            background: var(--accent);
            color: #fff7ef;
        }
        .secondary {
            background: transparent;
            color: var(--ink);
            border: 1px solid var(--line);
        }
        .note-card {
            background: linear-gradient(180deg, rgba(23, 32, 51, 0.96), rgba(34, 84, 61, 0.88));
            color: #f8fafc;
        }
        .note-card h2 {
            margin-top: 0;
            font-size: 26px;
        }
        .note-card p,
        .note-card li {
            font-family: "Trebuchet MS", Arial, sans-serif;
            line-height: 1.7;
            color: rgba(248, 250, 252, 0.88);
        }
        .feature-list {
            padding-left: 18px;
            margin: 20px 0 0;
        }
        @media (max-width: 820px) {
            .hero {
                grid-template-columns: 1fr;
            }
            .panel {
                padding: 28px;
            }
        }
    </style>
</head>
<body>
    <div class="shell">
        <div class="hero">
            <section class="panel">
                <div class="eyebrow">Private Writing Space</div>
                <h1>Secret Journal System</h1>
                <p class="lead">A cleaner journal portal for sign up, sign in, and private session-based access. This version can keep working for demos even when MySQL is not configured yet.</p>
                <div class="actions">
                    <a class="primary" href="register.jsp">Create Account</a>
                    <a class="secondary" href="login.jsp">Login</a>
                </div>
            </section>
            <aside class="panel note-card">
                <h2>What works now</h2>
                <p>No more blank failure screens. Registration, login, dashboard access, and logout are all connected.</p>
                <ul class="feature-list">
                    <li class="feature">Cleaner registration and login pages</li>
                    <li class="feature">Session-protected dashboard</li>
                    <li class="feature">Local fallback storage for demo users</li>
                </ul>
            </aside>
        </div>
    </div>
</body>
</html>
