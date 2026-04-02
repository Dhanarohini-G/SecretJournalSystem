package dao;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardOpenOption;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.User;
import util.DBConnection;

public class UserDAO {

    private static final Path USER_STORE = Paths.get(System.getProperty("java.io.tmpdir"), "secret-journal-users.txt");

    public boolean registerUser(User user) throws SQLException {
        String query = "INSERT INTO users(username, password) VALUES(?, ?)";

        try {
            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(query)) {

                ps.setString(1, user.getUsername());
                ps.setString(2, user.getPassword());

                return ps.executeUpdate() > 0;
            }
        } catch (SQLException e) {
            return registerUserInFile(user);
        }
    }

    public boolean validateUser(User user) throws SQLException {
        String query = "SELECT username FROM users WHERE username = ? AND password = ?";

        try {
            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(query)) {
                ps.setString(1, user.getUsername());
                ps.setString(2, user.getPassword());

                try (ResultSet rs = ps.executeQuery()) {
                    return rs.next();
                }
            }
        } catch (SQLException e) {
            return validateUserInFile(user);
        }
    }

    public boolean userExists(String username) throws SQLException {
        String query = "SELECT username FROM users WHERE username = ?";

        try {
            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(query)) {
                ps.setString(1, username);

                try (ResultSet rs = ps.executeQuery()) {
                    return rs.next();
                }
            }
        } catch (SQLException e) {
            return userExistsInFile(username);
        }
    }

    private boolean registerUserInFile(User user) throws SQLException {
        synchronized (UserDAO.class) {
            try {
                ensureUserStore();

                if (userExistsInFile(user.getUsername())) {
                    return false;
                }

                String record = encode(user.getUsername()) + "\t" + encode(user.getPassword()) + System.lineSeparator();
                Files.writeString(USER_STORE, record, StandardCharsets.UTF_8, StandardOpenOption.APPEND);
                return true;
            } catch (IOException ioException) {
                throw new SQLException("Unable to write local user store.", ioException);
            }
        }
    }

    private boolean validateUserInFile(User user) throws SQLException {
        synchronized (UserDAO.class) {
            try {
                ensureUserStore();

                for (String line : Files.readAllLines(USER_STORE, StandardCharsets.UTF_8)) {
                    String[] parts = line.split("\t", 2);
                    if (parts.length == 2
                            && decode(parts[0]).equals(user.getUsername())
                            && decode(parts[1]).equals(user.getPassword())) {
                        return true;
                    }
                }
                return false;
            } catch (IOException ioException) {
                throw new SQLException("Unable to read local user store.", ioException);
            }
        }
    }

    private boolean userExistsInFile(String username) throws SQLException {
        synchronized (UserDAO.class) {
            try {
                ensureUserStore();

                for (String line : Files.readAllLines(USER_STORE, StandardCharsets.UTF_8)) {
                    String[] parts = line.split("\t", 2);
                    if (parts.length == 2 && decode(parts[0]).equals(username)) {
                        return true;
                    }
                }
                return false;
            } catch (IOException ioException) {
                throw new SQLException("Unable to read local user store.", ioException);
            }
        }
    }

    private void ensureUserStore() throws IOException {
        Path parent = USER_STORE.getParent();
        if (parent != null && Files.notExists(parent)) {
            Files.createDirectories(parent);
        }
        if (Files.notExists(USER_STORE)) {
            Files.createFile(USER_STORE);
        }
    }

    private String encode(String value) {
        return value.replace("\\", "\\\\").replace("\t", "\\t").replace("\n", "\\n").replace("\r", "\\r");
    }

    private String decode(String value) {
        List<Character> chars = new ArrayList<>();
        boolean escaping = false;

        for (char ch : value.toCharArray()) {
            if (escaping) {
                if (ch == 't') {
                    chars.add('\t');
                } else if (ch == 'n') {
                    chars.add('\n');
                } else if (ch == 'r') {
                    chars.add('\r');
                } else {
                    chars.add(ch);
                }
                escaping = false;
            } else if (ch == '\\') {
                escaping = true;
            } else {
                chars.add(ch);
            }
        }

        StringBuilder builder = new StringBuilder(chars.size());
        for (char ch : chars) {
            builder.append(ch);
        }
        return builder.toString();
    }
}
