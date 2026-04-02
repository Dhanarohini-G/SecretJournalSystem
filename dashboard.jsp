<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="dao.JournalDAO" %>
<%@ page import="model.JournalEntry" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp?error=Please+login+first.");
        return;
    }

    String error = request.getParameter("error");
    String message = request.getParameter("message");
    List<JournalEntry> entries = null;
    String loadError = null;

    try {
        JournalDAO dao = new JournalDAO();
        entries = dao.getEntriesByUsername(username);
    } catch (Exception e) {
        loadError = "Could not load journal entries right now.";
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Secret Journal - Dashboard</title>
    <style>
        :root {
            --ink: #172033;
            --card: rgba(255, 255, 255, 0.9);
            --line: rgba(23, 32, 51, 0.1);
            --accent: #22543d;
            --warm: #ba4a32;
            --blue: #0f4c81;
        }
        body {
            font-family: Georgia, "Times New Roman", serif;
            background:
                radial-gradient(circle at top left, rgba(34, 84, 61, 0.18), transparent 30%),
                radial-gradient(circle at top right, rgba(186, 74, 50, 0.16), transparent 26%),
                linear-gradient(135deg, #eef6f0, #f7f5ef 48%, #fff8ef);
            margin: 0;
            color: var(--ink);
            min-height: 100vh;
        }
        .shell {
            max-width: 1180px;
            margin: 0 auto;
            padding: 48px 24px 64px;
        }
        .topbar {
            display: flex;
            justify-content: space-between;
            gap: 16px;
            align-items: center;
            margin-bottom: 20px;
        }
        .welcome {
            text-transform: uppercase;
            letter-spacing: 0.18em;
            font-size: 12px;
            color: #4b5563;
        }
        .hero {
            display: grid;
            grid-template-columns: 0.95fr 1.05fr;
            gap: 28px;
        }
        .panel {
            background: var(--card);
            border: 1px solid var(--line);
            border-radius: 28px;
            padding: 32px;
            box-shadow: 0 24px 60px rgba(15, 23, 42, 0.12);
            backdrop-filter: blur(12px);
        }
        .hero h1 {
            font-size: clamp(40px, 6vw, 68px);
            line-height: 0.95;
            margin: 14px 0 18px;
        }
        .copy,
        label,
        input,
        textarea,
        .entry-meta,
        .note,
        .empty {
            font-family: "Trebuchet MS", Arial, sans-serif;
        }
        .copy,
        .entry-body,
        .empty {
            line-height: 1.7;
            color: #334155;
        }
        .logout {
            display: inline-block;
            padding: 10px 16px;
            border-radius: 999px;
            text-decoration: none;
            background: var(--warm);
            color: #ffffff;
            font-family: "Trebuchet MS", Arial, sans-serif;
            font-weight: bold;
        }
        .note {
            margin: 14px 0 0;
            padding: 12px 14px;
            border-radius: 14px;
        }
        .error {
            background: #fee2e2;
            color: #991b1b;
        }
        .success {
            background: #dcfce7;
            color: #166534;
        }
        .form-grid {
            display: grid;
            gap: 14px;
            margin-top: 24px;
        }
        input,
        textarea {
            width: 100%;
            box-sizing: border-box;
            border-radius: 14px;
            border: 1px solid rgba(23, 32, 51, 0.14);
            background: rgba(255, 255, 255, 0.84);
            padding: 14px;
        }
        textarea {
            min-height: 180px;
            resize: vertical;
        }
        button {
            border: 0;
            border-radius: 999px;
            background: var(--accent);
            color: #ffffff;
            font-weight: bold;
            cursor: pointer;
            padding: 14px 20px;
            font-family: "Trebuchet MS", Arial, sans-serif;
        }
        .entries {
            display: grid;
            gap: 16px;
            margin-top: 20px;
        }
        .entry {
            background: rgba(255, 255, 255, 0.72);
            border: 1px solid var(--line);
            border-radius: 20px;
            padding: 20px;
        }
        .entry h3 {
            margin: 0 0 8px;
            font-size: 24px;
        }
        .entry-meta {
            color: #64748b;
            font-size: 13px;
            margin-bottom: 12px;
        }
        .entry-body {
            white-space: pre-wrap;
        }
        .empty {
            padding: 20px;
            border-radius: 18px;
            background: rgba(15, 76, 129, 0.06);
        }
        @media (max-width: 960px) {
            .hero {
                grid-template-columns: 1fr;
            }
            .topbar {
                flex-direction: column;
                align-items: flex-start;
            }
        }
    </style>
</head>
<body>
    <div class="shell">
        <div class="topbar">
            <div>
                <div class="welcome">Signed In</div>
                <div class="copy">Hello, <strong><%= username %></strong></div>
            </div>
            <a class="logout" href="logout">Logout</a>
        </div>

        <div class="hero">
            <section class="panel">
                <div class="welcome">Write Today</div>
                <h1>Your journal lives here.</h1>
                <p class="copy">Capture thoughts, moments, plans, or reflections. Each saved entry stays linked to your account and appears in your journal timeline.</p>

                <% if (error != null && !error.isEmpty()) { %>
                    <div class="note error"><%= error %></div>
                <% } %>

                <% if (message != null && !message.isEmpty()) { %>
                    <div class="note success"><%= message %></div>
                <% } %>

                <% if (loadError != null) { %>
                    <div class="note error"><%= loadError %></div>
                <% } %>

                <form action="addJournal" method="post" class="form-grid">
                    <div>
                        <label for="title">Entry Title</label>
                        <input id="title" type="text" name="title" placeholder="A quiet morning, Project notes, Today's thoughts..." required>
                    </div>

                    <div>
                        <label for="content">Your Journal</label>
                        <textarea id="content" name="content" placeholder="Write what happened, what you learned, or what you want to remember..." required></textarea>
                    </div>

                    <div>
                        <button type="submit">Save Entry</button>
                    </div>
                </form>
            </section>

            <aside class="panel">
                <div class="welcome">Journal Timeline</div>
                <p class="copy">Your most recent entries appear first.</p>

                <div class="entries">
                    <% if (entries == null || entries.isEmpty()) { %>
                        <div class="empty">No journal entries yet. Write your first one using the form on the left.</div>
                    <% } else { %>
                        <% for (JournalEntry entry : entries) { %>
                            <article class="entry">
                                <h3><%= entry.getTitle() %></h3>
                                <div class="entry-meta"><%= entry.getCreatedAt() %></div>
                                <div class="entry-body"><%= entry.getContent() %></div>
                            </article>
                        <% } %>
                    <% } %>
                </div>
            </aside>
        </div>
    </div>
</body>
</html>
