package daos;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.sql.SQLException;

import org.junit.jupiter.api.Test;

public class ReservationDaoErrorTest {

    @Test
    void detectsUnknownStatusColumnErrors() {
        ReservationDao dao = new ReservationDao();
        SQLException e1 = new SQLException("Unknown column 'res_status' in 'field list'");
        SQLException e2 = new SQLException("column not found: RES_STATUS");
        assertTrue(dao.isUnknownStatusColumnError(e1));
        assertTrue(dao.isUnknownStatusColumnError(e2));
    }

    @Test
    void ignoresUnrelatedSqlErrors() {
        ReservationDao dao = new ReservationDao();
        SQLException e = new SQLException("syntax error near 'FROM'");
        assertFalse(dao.isUnknownStatusColumnError(e));
    }
}
