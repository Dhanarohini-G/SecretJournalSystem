package controller;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

import dao.JournalDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.JournalEntry;

@WebServlet("/addJournal")
public class AddJournalServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login.jsp?error=" + encode("Please login first."));
            return;
        }

        String username = (String) session.getAttribute("username");
        String title = request.getParameter("title") == null ? "" : request.getParameter("title").trim();
        String content = request.getParameter("content") == null ? "" : request.getParameter("content").trim();

        if (title.isEmpty() || content.isEmpty()) {
            response.sendRedirect("dashboard.jsp?error=" + encode("Title and journal content are required."));
            return;
        }

        JournalEntry entry = new JournalEntry();
        entry.setUsername(username);
        entry.setTitle(title);
        entry.setContent(content);

        JournalDAO dao = new JournalDAO();

        try {
            dao.addEntry(entry);
            response.sendRedirect("dashboard.jsp?message=" + encode("Journal entry saved successfully."));
        } catch (IOException e) {
            response.sendRedirect("dashboard.jsp?error=" + encode("Could not save your journal entry."));
        }
    }

    private String encode(String value) {
        return URLEncoder.encode(value, StandardCharsets.UTF_8);
    }
}
