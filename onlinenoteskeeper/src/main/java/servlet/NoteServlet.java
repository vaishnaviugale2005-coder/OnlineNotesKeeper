package servlet;

import dao.NoteDAO;
import model.Note;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/notes")
public class NoteServlet extends HttpServlet {
    private NoteDAO noteDAO;

    @Override
    public void init() {
        noteDAO = new NoteDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            if (action == null) action = "list";
            switch (action) {
                case "new":
                    showForm(request, response);
                    break;
                case "insert":
                    insertNote(request, response);
                    break;
                case "delete":
                    deleteNote(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "update":
                    updateNote(request, response);
                    break;
                default:
                    listNotes(request, response);
                    break;
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void listNotes(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException, ServletException {
        List<Note> notes = noteDAO.selectAllNotes();
        request.setAttribute("listNotes", notes);
        RequestDispatcher dispatcher = request.getRequestDispatcher("note-list.jsp");
        dispatcher.forward(request, response);
    }

    private void showForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("note-form.jsp");
        dispatcher.forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Note existingNote = noteDAO.selectNote(id);
        RequestDispatcher dispatcher = request.getRequestDispatcher("note-form.jsp");
        request.setAttribute("note", existingNote);
        dispatcher.forward(request, response);
    }

    private void insertNote(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        String title = request.getParameter("title");
        String content = request.getParameter("content");
        Note newNote = new Note(title, content);
        noteDAO.insertNote(newNote);
        response.sendRedirect("notes");
    }

    private void updateNote(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String title = request.getParameter("title");
        String content = request.getParameter("content");
        Note note = new Note(id, title, content);
        noteDAO.updateNote(note);
        response.sendRedirect("notes");
    }

    private void deleteNote(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        noteDAO.deleteNote(id);
        response.sendRedirect("notes");
    }
}
