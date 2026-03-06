package daos;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import models.Bill;
import utils.DBCon;

public class BillDao {

    public void archiveBill(Connection con, int reservationId, String invoiceNo, String guestName, double totalAmount, String status) throws SQLException {
        String idSql = "SELECT COALESCE(MAX(bill_id), 0) + 1 AS next_id FROM bill_history";
        String sql = "INSERT INTO bill_history (bill_id, res_id, bill_name, bill_total, bill_status) VALUES (?, ?, ?, ?, ?)";
        
        int nextBillId = 1;
        try (PreparedStatement ps = con.prepareStatement(idSql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                nextBillId = rs.getInt("next_id");
            }
        }

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, nextBillId);
            ps.setInt(2, reservationId);
            ps.setString(3, guestName + " (Inv: " + invoiceNo + ")");
            ps.setDouble(4, totalAmount);
            ps.setString(5, status);
            ps.executeUpdate();
        }
    }

    public List<Bill> getBillHistory() throws SQLException {
        List<Bill> history = new ArrayList<>();
        String sql = "SELECT bill_id, res_id, bill_name, bill_total, bill_status FROM bill_history ORDER BY bill_id DESC";
        try (Connection con = DBCon.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Bill bill = new Bill();
                bill.setId(rs.getInt("bill_id"));
                bill.setReservationId(rs.getInt("res_id"));
                bill.setGuestName(rs.getString("bill_name"));
                bill.setTotalAmount(rs.getDouble("bill_total"));
                bill.setStatus(rs.getString("bill_status"));
                history.add(bill);
            }
        }
        return history;
    }

    // Keep the old methods if needed or replace them if they were for a different structure
    // Since the user explicitly showed the table structure, I will focus on that.
}

