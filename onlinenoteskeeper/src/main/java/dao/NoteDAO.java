package dao;

import java.sql.*;
import java.util.*;
import model.Note;

public class NoteDAO {
    private String jdbcURL = "jdbc:postgresql://localhost:5432/notes_db";
    private String jdbcUsername = "postgres";
    private String jdbcPassword = "System";

    private static final String INSERT_NOTE = "INSERT INTO notes (title, content) VALUES (?, ?)";
    private static final String SELECT_NOTE_BY_ID = "SELECT id, title, content FROM notes WHERE id = ?";
    private static final String SELECT_ALL_NOTES = "SELECT * FROM notes";
    private static final String DELETE_NOTE = "DELETE FROM notes WHERE id = ?";
    private static final String UPDATE_NOTE = "UPDATE notes SET title = ?, content = ? WHERE id = ?";

    protected Connection getConnection() {
        Connection connection = null;
        try {
            Class.forName("org.postgresql.Driver");  
            connection = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return connection;
    }


    public void insertNote(Note note) throws SQLException {
        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(INSERT_NOTE)) {
            ps.setString(1, note.getTitle());
            ps.setString(2, note.getContent());
            ps.executeUpdate();
        }
    }

    public Note selectNote(int id) {
        Note note = null;
        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(SELECT_NOTE_BY_ID)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                note = new Note(id, rs.getString("title"), rs.getString("content"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return note;
    }

    public List<Note> selectAllNotes() {
        List<Note> notes = new ArrayList<>();
        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(SELECT_ALL_NOTES)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                notes.add(new Note(rs.getInt("id"), rs.getString("title"), rs.getString("content")));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return notes;
    }

    public boolean deleteNote(int id) throws SQLException {
        boolean rowDeleted;
        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(DELETE_NOTE)) {
            ps.setInt(1, id);
            rowDeleted = ps.executeUpdate() > 0;
        }
        return rowDeleted;
    }

    public boolean updateNote(Note note) throws SQLException {
        boolean rowUpdated;
        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(UPDATE_NOTE)) {
            ps.setString(1, note.getTitle());
            ps.setString(2, note.getContent());
            ps.setInt(3, note.getId());
            rowUpdated = ps.executeUpdate() > 0;
        }
        return rowUpdated;
    }
}
