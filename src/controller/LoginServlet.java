package controller;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.sql.SQLException;

import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username") == null ? "" : request.getParameter("username").trim();
        String password = request.getParameter("password") == null ? "" : request.getParameter("password").trim();

        if (username.isEmpty() || password.isEmpty()) {
            response.sendRedirect("login.jsp?error=" + encode("Username and password are required."));
            return;
        }

        User user = new User();
        user.setUsername(username);
        user.setPassword(password);

        UserDAO dao = new UserDAO();

        try {
            if (dao.validateUser(user)) {
                HttpSession session = request.getSession();
                session.setAttribute("username", username);
                response.sendRedirect("dashboard.jsp");
            } else {
                response.sendRedirect("login.jsp?error=" + encode("Invalid username or password."));
            }
        } catch (SQLException e) {
            response.sendRedirect("login.jsp?error=" + encode("Login is temporarily unavailable. Please try again."));
        }
    }

    private String encode(String value) {
        return URLEncoder.encode(value, StandardCharsets.UTF_8);
    }
}
