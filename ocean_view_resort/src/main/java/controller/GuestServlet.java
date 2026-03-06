package controller;

import java.io.IOException;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;
import java.util.List;

import daos.GuestDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import models.Guest;

@WebServlet("/guest")
public class GuestServlet extends HttpServlet {

    private final GuestDao guestDao = new GuestDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAuthenticated(request)) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        try {
            List<Guest> guests = guestDao.findAll();
            request.setAttribute("guests", guests);
        } catch (SQLException e) {
            request.setAttribute("errorMessage", "Unable to load guests. Please try again.");
        }
        request.getRequestDispatcher("/view/guest.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAuthenticated(request)) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            handleDelete(request, response);
            return;
        }
        String name = trim(request.getParameter("name"));
        String contact = trim(request.getParameter("contact"));
        String address = trim(request.getParameter("address"));
        if (isBlank(name) || isBlank(contact) || isBlank(address)) {
            request.setAttribute("errorMessage", "Please fill in all required fields.");
            request.setAttribute("name", name);
            request.setAttribute("contact", contact);
            request.setAttribute("address", address);
            try {
                List<Guest> guests = guestDao.findAll();
                request.setAttribute("guests", guests);
            } catch (SQLException ignored) {
            }
            request.getRequestDispatcher("/view/guest.jsp").forward(request, response);
            return;
        }
        Guest guest = new Guest();
        guest.setName(name);
        guest.setNumber(contact);
        guest.setAddress(address);
        try {
            guestDao.save(guest);
            response.sendRedirect(request.getContextPath() + "/guest?success=1");
        } catch (SQLException e) {
            request.setAttribute("errorMessage", "An error occurred while saving the guest. Please try again.");
            request.setAttribute("name", name);
            request.setAttribute("contact", contact);
            request.setAttribute("address", address);
            try {
                List<Guest> guests = guestDao.findAll();
                request.setAttribute("guests", guests);
            } catch (SQLException ignored) {
            }
            request.getRequestDispatcher("/view/guest.jsp").forward(request, response);
        }
    }

    private void handleDelete(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String idParam = request.getParameter("id");
        if (idParam == null) {
            response.sendRedirect(request.getContextPath() + "/guest?deleteError=1");
            return;
        }
        int id;
        try {
            id = Integer.parseInt(idParam);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/guest?deleteError=1");
            return;
        }
        try {
            boolean deleted = guestDao.deleteById(id);
            if (deleted) {
                response.sendRedirect(request.getContextPath() + "/guest?deleted=1");
            } else {
                response.sendRedirect(request.getContextPath() + "/guest?deleteError=notfound");
            }
        } catch (SQLException e) {
            if (e instanceof SQLIntegrityConstraintViolationException) {
                response.sendRedirect(request.getContextPath() + "/guest?deleteError=constraint");
            } else {
                response.sendRedirect(request.getContextPath() + "/guest?deleteError=1");
            }
        }
    }

    private boolean isAuthenticated(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute("loggedUser") != null;
    }

    private String trim(String value) {
        return value == null ? null : value.trim();
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }
}
