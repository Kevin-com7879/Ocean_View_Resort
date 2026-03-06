package daos;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import models.Guest;
import utils.DBCon;

public class GuestDao {

    public void save(Guest guest) throws SQLException {
        String idSql = "SELECT COALESCE(MAX(guest_id), 0) + 1 AS next_id FROM guest";
        String insertSql = "INSERT INTO guest (guest_id, guest_name, guest_numer, guest_address) VALUES (?, ?, ?, ?)";
        Connection con = null;
        try {
            con = DBCon.getConnection();
            con.setAutoCommit(false);

            int nextId = 1;
            try (PreparedStatement idPs = con.prepareStatement(idSql);
                 ResultSet rs = idPs.executeQuery()) {
                if (rs.next()) {
                    nextId = rs.getInt("next_id");
                }
            }

            try (PreparedStatement ps = con.prepareStatement(insertSql)) {
                ps.setInt(1, nextId);
                ps.setString(2, guest.getName());
                ps.setString(3, guest.getNumber());
                ps.setString(4, guest.getAddress());
                ps.executeUpdate();
            }

            con.commit();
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

    public Guest findById(int id) throws SQLException {
        String sql = "SELECT guest_id, guest_name, guest_numer, guest_address FROM guest WHERE guest_id = ?";
        try (Connection con = DBCon.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Guest guest = new Guest();
                    guest.setId(rs.getInt("guest_id"));
                    guest.setName(rs.getString("guest_name"));
                    guest.setNumber(rs.getString("guest_numer"));
                    guest.setAddress(rs.getString("guest_address"));
                    return guest;
                }
            }
        }
        return null;
    }

    public List<Guest> findAll() throws SQLException {
        String sql = "SELECT guest_id, guest_name, guest_numer, guest_address FROM guest ORDER BY guest_id ASC";
        List<Guest> guests = new ArrayList<>();
        try (Connection con = DBCon.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Guest guest = new Guest();
                guest.setId(rs.getInt("guest_id"));
                guest.setName(rs.getString("guest_name"));
                guest.setNumber(rs.getString("guest_numer"));
                guest.setAddress(rs.getString("guest_address"));
                guests.add(guest);
            }
        }
        return guests;
    }

    public boolean deleteById(int id) throws SQLException {
        String sql = "DELETE FROM guest WHERE guest_id = ?";
        try (Connection con = DBCon.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            int affected = ps.executeUpdate();
            return affected > 0;
        }
    }
}
