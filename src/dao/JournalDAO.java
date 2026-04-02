package dao;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardOpenOption;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

import model.JournalEntry;

public class JournalDAO {

    private static final Path JOURNAL_STORE = Paths.get(System.getProperty("java.io.tmpdir"), "secret-journal-entries.txt");
    private static final DateTimeFormatter DISPLAY_FORMAT = DateTimeFormatter.ofPattern("dd MMM yyyy hh:mm a");

    public void addEntry(JournalEntry entry) throws IOException {
        synchronized (JournalDAO.class) {
            ensureStore();

            if (entry.getCreatedAt() == null || entry.getCreatedAt().isBlank()) {
                entry.setCreatedAt(LocalDateTime.now().format(DISPLAY_FORMAT));
            }

            String record = encode(entry.getUsername()) + "\t"
                    + encode(entry.getTitle()) + "\t"
                    + encode(entry.getContent()) + "\t"
                    + encode(entry.getCreatedAt()) + System.lineSeparator();

            Files.writeString(JOURNAL_STORE, record, StandardCharsets.UTF_8, StandardOpenOption.APPEND);
        }
    }

    public List<JournalEntry> getEntriesByUsername(String username) throws IOException {
        synchronized (JournalDAO.class) {
            ensureStore();

            List<JournalEntry> entries = new ArrayList<>();
            for (String line : Files.readAllLines(JOURNAL_STORE, StandardCharsets.UTF_8)) {
                String[] parts = line.split("\t", 4);
                if (parts.length != 4) {
                    continue;
                }

                String storedUser = decode(parts[0]);
                if (!storedUser.equals(username)) {
                    continue;
                }

                JournalEntry entry = new JournalEntry();
                entry.setUsername(storedUser);
                entry.setTitle(decode(parts[1]));
                entry.setContent(decode(parts[2]));
                entry.setCreatedAt(decode(parts[3]));
                entries.add(entry);
            }

            Collections.reverse(entries);
            return entries;
        }
    }

    private void ensureStore() throws IOException {
        Path parent = JOURNAL_STORE.getParent();
        if (parent != null && Files.notExists(parent)) {
            Files.createDirectories(parent);
        }
        if (Files.notExists(JOURNAL_STORE)) {
            Files.createFile(JOURNAL_STORE);
        }
    }

    private String encode(String value) {
        return value.replace("\\", "\\\\").replace("\t", "\\t").replace("\n", "\\n").replace("\r", "\\r");
    }

    private String decode(String value) {
        StringBuilder builder = new StringBuilder();
        boolean escaping = false;

        for (char ch : value.toCharArray()) {
            if (escaping) {
                if (ch == 't') {
                    builder.append('\t');
                } else if (ch == 'n') {
                    builder.append('\n');
                } else if (ch == 'r') {
                    builder.append('\r');
                } else {
                    builder.append(ch);
                }
                escaping = false;
            } else if (ch == '\\') {
                escaping = true;
            } else {
                builder.append(ch);
            }
        }

        return builder.toString();
    }
}
