package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;

import daos.BillDao;
import daos.ReservationDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import models.Bill;
import utils.DBCon;
import utils.Nights;

@WebServlet("/payReservation")
public class PaymentServlet extends HttpServlet {

    private final ReservationDao reservationDao = new ReservationDao();
    private final BillDao billDao = new BillDao();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAuthenticated(request)) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.isEmpty()) {
            writeJson(response, HttpServletResponse.SC_BAD_REQUEST, "{\"success\":false,\"error\":\"Missing reservation id\"}");
            return;
        }
        int id;
        try {
            id = Integer.parseInt(idParam);
        } catch (NumberFormatException e) {
            writeJson(response, HttpServletResponse.SC_BAD_REQUEST, "{\"success\":false,\"error\":\"Invalid reservation id\"}");
            return;
        }

        Connection con = null;
        String responseJson = null;
        int responseStatus = HttpServletResponse.SC_OK;

        try {
            con = DBCon.getConnection();
            con.setAutoCommit(false);

            String selectSql = "SELECT res_id, res_name, res_check_in, res_check_out, res_night_price FROM reservation WHERE res_id = ?";
            String statusSql = "SELECT res_status FROM reservation WHERE res_id = ?";
            
            int resId = 0;
            String guestName = null;
            java.sql.Date checkIn = null;
            java.sql.Date checkOut = null;
            double nightPrice = 0;
            String currentStatus = "Pending";

            try (PreparedStatement ps = con.prepareStatement(selectSql)) {
                ps.setInt(1, id);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        resId = rs.getInt("res_id");
                        guestName = rs.getString("res_name");
                        checkIn = rs.getDate("res_check_in");
                        checkOut = rs.getDate("res_check_out");
                        nightPrice = rs.getDouble("res_night_price");
                    }
                }
            }

            if (resId == 0) {
                con.rollback();
                writeJson(response, HttpServletResponse.SC_NOT_FOUND, "{\"success\":false,\"error\":\"Reservation not found\"}");
                return;
            }

            try (PreparedStatement ps = con.prepareStatement(statusSql)) {
                ps.setInt(1, id);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        currentStatus = rs.getString("res_status");
                    }
                }
            } catch (SQLException ignored) {}

            long nights = Nights.calculateNights(checkIn, checkOut);
            double totalAmount = nights * nightPrice;

            String action = request.getParameter("action");
            if ("archive".equals(action)) {
                String invoiceNo = request.getParameter("invoiceNo");
                if (invoiceNo == null || invoiceNo.isEmpty()) invoiceNo = "INV-" + System.currentTimeMillis();

                // If status is null or not Paid, we still allow if coming from the UI which just did Pay Now
                billDao.archiveBill(con, resId, invoiceNo, guestName, totalAmount, "Paid");
                reservationDao.archiveReservation(con, resId, "complete");
                
                con.commit();
                responseJson = "{\"success\":true,\"archived\":true}";
            } else {
                // Normal payment flow
                String updateSql = "UPDATE reservation SET res_status = ? WHERE res_id = ?";
                try (PreparedStatement ps = con.prepareStatement(updateSql)) {
                    ps.setString(1, "Paid");
                    ps.setInt(2, resId);
                    ps.executeUpdate();
                } catch (SQLException ignored) {}

                con.commit();
                
                StringBuilder json = new StringBuilder();
                json.append("{");
                json.append("\"success\":true,");
                json.append("\"reservationId\":").append(resId).append(",");
                json.append("\"guestName\":\"").append(escapeJson(guestName)).append("\",");
                json.append("\"totalAmount\":").append(totalAmount).append(",");
                json.append("\"status\":\"Paid\"");
                json.append("}");
                responseJson = json.toString();
            }
        } catch (Exception e) {
            if (con != null) {
                try { con.rollback(); } catch (SQLException ignored) {}
            }
            e.printStackTrace(); 
            responseStatus = HttpServletResponse.SC_INTERNAL_SERVER_ERROR;
            String errorMsg = e.getMessage() != null ? e.getMessage() : e.toString();
            responseJson = "{\"success\":false,\"error\":\"" + escapeJson("Error: " + errorMsg) + "\"}";
        } finally {
            if (con != null) {
                try { con.close(); } catch (SQLException ignored) {}
            }
            if (responseJson != null) {
                writeJson(response, responseStatus, responseJson);
            }
        }
    }

    String escapeJson(String input) {
        if (input == null) return "";
        return input.replace("\\", "\\\\")
                    .replace("\"", "\\\"")
                    .replace("\b", "\\b")
                    .replace("\f", "\\f")
                    .replace("\n", "\\n")
                    .replace("\r", "\\r")
                    .replace("\t", "\\t");
    }

    private boolean isAuthenticated(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute("loggedUser") != null;
    }

    private void writeJson(HttpServletResponse response, int status, String jsonBody) throws IOException {
        response.setStatus(status);
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        try (PrintWriter writer = response.getWriter()) {
            writer.write(jsonBody);
        }
    }
}
