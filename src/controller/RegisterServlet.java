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
import model.User;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username") == null ? "" : request.getParameter("username").trim();
        String password = request.getParameter("password") == null ? "" : request.getParameter("password").trim();

        if (username.isEmpty() || password.isEmpty()) {
            response.sendRedirect("register.jsp?error=" + encode("Username and password are required."));
            return;
        }

        User user = new User();
        user.setUsername(username);
        user.setPassword(password);

        UserDAO dao = new UserDAO();

        try {
            if (dao.userExists(username)) {
                response.sendRedirect("register.jsp?error=" + encode("Username already exists."));
                return;
            }

            if (dao.registerUser(user)) {
                response.sendRedirect("login.jsp?message=" + encode("Registration successful. Please log in."));
            } else {
                response.sendRedirect("register.jsp?error=" + encode("Registration failed. Please try again."));
            }
        } catch (SQLException e) {
            response.sendRedirect("register.jsp?error=" + encode(buildMessage(e)));
        }
    }

    private String encode(String value) {
        return URLEncoder.encode(value, StandardCharsets.UTF_8);
    }

    private String buildMessage(SQLException e) {
        String message = e.getMessage();
        if (message != null && message.toLowerCase().contains("local user store")) {
            return "Registration could not be saved. Please try again.";
        }
        return "Registration is temporarily unavailable. Please try again.";
    }
}
