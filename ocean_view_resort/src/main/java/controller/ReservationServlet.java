package controller;

import java.io.IOException;
import java.sql.Date;
import java.sql.SQLException;
import java.util.List;

import daos.GuestDao;
import daos.ReservationDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import models.Guest;
import models.Reservation;

@WebServlet("/reservation")
public class ReservationServlet extends HttpServlet {

    private final ReservationDao reservationDao = new ReservationDao();
    private final GuestDao guestDao = new GuestDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAuthenticated(request)) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        try {
            List<Reservation> reservations = reservationDao.findAll();
            request.setAttribute("reservations", reservations);
        } catch (SQLException e) {
            request.setAttribute("serverError", "Unable to load reservations. Please try again.");
        }
        request.getRequestDispatcher("/view/reservation.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAuthenticated(request)) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String guestIdParam = trim(request.getParameter("guestId"));
        String roomType = trim(request.getParameter("roomType"));
        String acType = trim(request.getParameter("acType"));
        String checkInParam = trim(request.getParameter("checkIn"));
        String checkOutParam = trim(request.getParameter("checkOut"));
        String priceParam = trim(request.getParameter("priceDisplay"));

        if (isBlank(guestIdParam) || isBlank(roomType) || isBlank(acType) || isBlank(checkInParam) || isBlank(checkOutParam) || isBlank(priceParam)) {
            request.setAttribute("serverError", "Please fill in all required fields.");
            request.getRequestDispatcher("/view/reservation.jsp").forward(request, response);
            return;
        }

        int guestId;
        try {
            guestId = Integer.parseInt(guestIdParam);
        } catch (NumberFormatException e) {
            request.setAttribute("serverError", "Invalid guest selection.");
            request.getRequestDispatcher("/view/reservation.jsp").forward(request, response);
            return;
        }

        Guest guest;
        try {
            guest = guestDao.findById(guestId);
        } catch (SQLException e) {
            request.setAttribute("serverError", "Unable to validate guest. Please try again.");
            request.getRequestDispatcher("/view/reservation.jsp").forward(request, response);
            return;
        }

        if (guest == null) {
            request.setAttribute("serverError", "Selected guest does not exist.");
            request.getRequestDispatcher("/view/reservation.jsp").forward(request, response);
            return;
        }

        Date checkInDate;
        Date checkOutDate;
        try {
            checkInDate = Date.valueOf(checkInParam);
            checkOutDate = Date.valueOf(checkOutParam);
        } catch (IllegalArgumentException e) {
            request.setAttribute("serverError", "Invalid date format.");
            request.getRequestDispatcher("/view/reservation.jsp").forward(request, response);
            return;
        }

        if (!checkOutDate.after(checkInDate)) {
            request.setAttribute("serverError", "Check-out date must be after check-in date.");
            request.getRequestDispatcher("/view/reservation.jsp").forward(request, response);
            return;
        }

        double nightPrice;
        try {
            nightPrice = Double.parseDouble(priceParam);
        } catch (NumberFormatException e) {
            request.setAttribute("serverError", "Price must be a valid number.");
            request.getRequestDispatcher("/view/reservation.jsp").forward(request, response);
            return;
        }

        if (nightPrice <= 0) {
            request.setAttribute("serverError", "Price must be greater than zero.");
            request.getRequestDispatcher("/view/reservation.jsp").forward(request, response);
            return;
        }

        Reservation reservation = new Reservation();
        reservation.setName(guest.getName());
        reservation.setRoomType(roomType);
        reservation.setAcType(acType);
        reservation.setCheckIn(checkInDate);
        reservation.setCheckOut(checkOutDate);
        reservation.setNightPrice(nightPrice);
        reservation.setStatus("Pending");

        try {
            boolean created = reservationDao.save(reservation);
            if (!created) {
                request.setAttribute("serverError", "A reservation with the same guest, room type and dates already exists.");
                request.getRequestDispatcher("/view/reservation.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/reservation?success=1");
            }
        } catch (SQLException e) {
            request.setAttribute("serverError", "An error occurred while saving the reservation. Please try again.");
            request.getRequestDispatcher("/view/reservation.jsp").forward(request, response);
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
