package daos;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import models.Reservation;
import utils.DBCon;
import utils.Nights;

public class ReservationDao {

    public boolean save(Reservation reservation) throws SQLException {
        String duplicateSql = "SELECT COUNT(*) FROM reservation WHERE res_name = ? AND res_room_type = ? AND res_check_in = ? AND res_check_out = ?";
        String idSql = "SELECT COALESCE(MAX(res_id), 0) + 1 AS next_id FROM reservation";
        String insertWithStatusSql = "INSERT INTO reservation (res_id, res_name, res_room_type, res_ac, res_check_in, res_check_out, res_night_price, res_status) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        String insertWithoutStatusSql = "INSERT INTO reservation (res_id, res_name, res_room_type, res_ac, res_check_in, res_check_out, res_night_price) VALUES (?, ?, ?, ?, ?, ?, ?)";
        Connection con = null;
        try {
            con = DBCon.getConnection();
            con.setAutoCommit(false);

            try (PreparedStatement duplicatePs = con.prepareStatement(duplicateSql)) {
                duplicatePs.setString(1, reservation.getName());
                duplicatePs.setString(2, reservation.getRoomType());
                duplicatePs.setDate(3, reservation.getCheckIn());
                duplicatePs.setDate(4, reservation.getCheckOut());
                try (ResultSet rs = duplicatePs.executeQuery()) {
                    if (rs.next()) {
                        int count = rs.getInt(1);
                        if (count > 0) {
                            con.rollback();
                            return false;
                        }
                    }
                }
            }

            int nextId = 1;
            try (PreparedStatement idPs = con.prepareStatement(idSql);
                 ResultSet rs = idPs.executeQuery()) {
                if (rs.next()) {
                    nextId = rs.getInt("next_id");
                }
            }

            boolean inserted = false;
            try (PreparedStatement insertPs = con.prepareStatement(insertWithStatusSql)) {
                insertPs.setInt(1, nextId);
                insertPs.setString(2, reservation.getName());
                insertPs.setString(3, reservation.getRoomType());
                insertPs.setString(4, reservation.getAcType());
                insertPs.setDate(5, reservation.getCheckIn());
                insertPs.setDate(6, reservation.getCheckOut());
                insertPs.setDouble(7, reservation.getNightPrice());
                insertPs.setString(8, reservation.getStatus() == null ? "Pending" : reservation.getStatus());
                insertPs.executeUpdate();
                inserted = true;
            } catch (SQLException e) {
                if (!isUnknownStatusColumnError(e)) {
                    throw e;
                }
            }

            if (!inserted) {
                try (PreparedStatement insertPs = con.prepareStatement(insertWithoutStatusSql)) {
                    insertPs.setInt(1, nextId);
                    insertPs.setString(2, reservation.getName());
                    insertPs.setString(3, reservation.getRoomType());
                    insertPs.setString(4, reservation.getAcType());
                    insertPs.setDate(5, reservation.getCheckIn());
                    insertPs.setDate(6, reservation.getCheckOut());
                    insertPs.setDouble(7, reservation.getNightPrice());
                    insertPs.executeUpdate();
                }
            }

            con.commit();
            return true;
        } catch (SQLException e) {
            if (con != null) {
                try {
                    con.rollback();
                } catch (SQLException ignored) {
                }
            }
            throw e;
        } finally {
            if (con != null) {
                try {
                    con.close();
                } catch (SQLException ignored) {
                }
            }
        }
    }

    public List<Reservation> findAll() throws SQLException {
        List<Reservation> reservations = new ArrayList<>();
        String sqlWithStatus = "SELECT res_id, res_name, res_room_type, res_ac, res_check_in, res_check_out, res_night_price, res_status FROM reservation ORDER BY res_id ASC";
        try (Connection con = DBCon.getConnection();
             PreparedStatement ps = con.prepareStatement(sqlWithStatus);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Reservation r = new Reservation();
                r.setId(rs.getInt("res_id"));
                r.setName(rs.getString("res_name"));
                r.setRoomType(rs.getString("res_room_type"));
                r.setAcType(rs.getString("res_ac"));
                r.setCheckIn(rs.getDate("res_check_in"));
                r.setCheckOut(rs.getDate("res_check_out"));
                r.setNightPrice(rs.getDouble("res_night_price"));
                try {
                    r.setStatus(rs.getString("res_status"));
                } catch (SQLException ignored) {
                }
                reservations.add(r);
            }
            return reservations;
        } catch (SQLException e) {
            if (!isUnknownStatusColumnError(e)) {
                throw e;
            }
        }

        String sqlWithoutStatus = "SELECT res_id, res_name, res_room_type, res_ac, res_check_in, res_check_out, res_night_price FROM reservation ORDER BY res_id ASC";
        try (Connection con = DBCon.getConnection();
             PreparedStatement ps = con.prepareStatement(sqlWithoutStatus);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Reservation r = new Reservation();
                r.setId(rs.getInt("res_id"));
                r.setName(rs.getString("res_name"));
                r.setRoomType(rs.getString("res_room_type"));
                r.setAcType(rs.getString("res_ac"));
                r.setCheckIn(rs.getDate("res_check_in"));
                r.setCheckOut(rs.getDate("res_check_out"));
                r.setNightPrice(rs.getDouble("res_night_price"));
                reservations.add(r);
            }
        }
        return reservations;
    }

    public void markPaid(int id) throws SQLException {
        String sqlWithStatus = "UPDATE reservation SET res_status = ? WHERE res_id = ?";
        try (Connection con = DBCon.getConnection();
             PreparedStatement ps = con.prepareStatement(sqlWithStatus)) {
            ps.setString(1, "Paid");
            ps.setInt(2, id);
            ps.executeUpdate();
            return;
        } catch (SQLException e) {
            if (!isUnknownStatusColumnError(e)) {
                throw e;
            }
        }
        try (Connection con = DBCon.getConnection();
             PreparedStatement ps = con.prepareStatement("UPDATE reservation SET res_name = res_name WHERE res_id = ?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    public void archiveReservation(Connection con, int resId, String status) throws SQLException {
        String selectSql = "SELECT res_name, res_room_type, res_check_in, res_check_out, res_night_price FROM reservation WHERE res_id = ?";
        String idSql = "SELECT COALESCE(MAX(res_his_id), 0) + 1 AS next_id FROM res_history";
        String insertSql = "INSERT INTO res_history (res_his_id, name, room_type, check_in, check_out, night_price, total, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        String deleteSql = "DELETE FROM reservation WHERE res_id = ?";

        String name = "", roomType = "";
        java.sql.Date checkIn = null, checkOut = null;
        double nightPrice = 0;
        boolean found = false;

        try (PreparedStatement ps = con.prepareStatement(selectSql)) {
            ps.setInt(1, resId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    name = rs.getString("res_name");
                    roomType = rs.getString("res_room_type");
                    checkIn = rs.getDate("res_check_in");
                    checkOut = rs.getDate("res_check_out");
                    nightPrice = rs.getDouble("res_night_price");
                    found = true;
                }
            }
        }

        if (!found) {
            throw new SQLException("Reservation ID " + resId + " not found for archiving.");
        }

        int nextHisId = 1;
        try (PreparedStatement ps = con.prepareStatement(idSql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                nextHisId = rs.getInt("next_id");
            }
        }

        long nights = Nights.calculateNights(checkIn, checkOut);
        double total = nights * nightPrice;

        try (PreparedStatement ps = con.prepareStatement(insertSql)) {
            ps.setInt(1, nextHisId);
            ps.setString(2, name != null ? name : "Unknown Guest");
            ps.setString(3, roomType != null ? roomType : "Standard");
            ps.setDate(4, checkIn);
            ps.setDate(5, checkOut);
            ps.setDouble(6, nightPrice);
            ps.setDouble(7, total);
            ps.setString(8, status);
            ps.executeUpdate();
        }

        try (PreparedStatement ps = con.prepareStatement(deleteSql)) {
            ps.setInt(1, resId);
            ps.executeUpdate();
        }
    }

    public List<Reservation> findAllHistory() throws SQLException {
        List<Reservation> history = new ArrayList<>();
        String sql = "SELECT res_his_id, name, room_type, check_in, check_out, night_price, total, status FROM res_history ORDER BY res_his_id DESC";
        try (Connection con = DBCon.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Reservation r = new Reservation();
                r.setId(rs.getInt("res_his_id"));
                r.setName(rs.getString("name"));
                r.setRoomType(rs.getString("room_type"));
                r.setCheckIn(rs.getDate("check_in"));
                r.setCheckOut(rs.getDate("check_out"));
                r.setNightPrice(rs.getDouble("night_price"));
                // We use nightPrice to store total in the model if needed, 
                // but let's just keep it simple as the model doesn't have a 'total' field.
                // We'll calculate it in the JSP or add it to the model.
                r.setStatus(rs.getString("status"));
                history.add(r);
            }
        }
        return history;
    }

    boolean isUnknownStatusColumnError(SQLException e) {
        String message = e.getMessage();
        if (message == null) {
            return false;
        }
        message = message.toLowerCase();
        return message.contains("res_status") || message.contains("unknown column");
    }
}
